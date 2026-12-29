from pathlib import Path
import numpy as np,subprocess as sp,sys
T=Path(__file__).parent
exe=Path(sys.argv[1])
bundle=Path(sys.argv[2])
def run(x,k,b,s,compare=0):
 f=sp.run([exe,bundle,str(x.shape[1]),str(x.shape[0]),str(k),'1',str(b),str(s),str(compare),'0'],input=x.tobytes(),capture_output=True,check=True)
 if b==33 and not compare and b'Metal' not in f.stderr and 'gpu' in sys.argv:raise Exception(f.stderr.decode())
 return np.frombuffer(f.stdout,dtype=x.dtype).reshape(x.shape)
if __name__=='__main__':
 y,x=np.mgrid[:96,:160].astype('float32');x/=159;y/=95
 a=np.stack([np.ones_like(x),x,y,.6*x+.4*y],2)
 a[5:25,13:110,1:]=[.68,.37,.22];a[56:70,:,1:]=.003
 for b in (8,16,32,33):
  for s in (1,2,3):
   scale=255 if b==8 else 32768 if b==16 else 1
   q=np.round(a*scale).astype('uint8' if b==8 else 'uint16') if b<32 else a.copy()
   if b>=32:q[75:85,44:70,1:]=[2.2,1.3,1.05]
   if b==33:q=q[:,:,::-1].copy()
   assert np.array_equal(run(q,0,b,s,1),q)
   r=run(q,0,b,s); assert np.isfinite(r).all()
   if b>=32:assert r.max()>1
   print('pass',b,s,round(float(r.max()/scale),4),flush=True)
 a[75:85,44:70,1:]=[2.2,1.3,1.05]
 a[:8,:,:]*=.5
 for k in range(10):
  errs=[]
  for s in (1,2,3):
   r=run(a,k,32,s);g=run(a[:,:,::-1],k,33,s)[:,:,::-1]
   assert abs(r-g).max() < 0.00002
   errs.append(float(abs(r-g).max()))
  print(k,errs,flush=True)
