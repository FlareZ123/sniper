// Shape-specific integer necessary energy and parallelogram transfer tests.
// Requires N,p,b[],cnt indices 1..p/2, cls(), costf().
int b2(int a){return a*(a-1)/2;}
int minb2(int s,int k){return k*b2(s/k)+(s%k)*(s/k);}
int liveSizes(){int live=0;for(int m=N;m<=2*N-4;m++){int x=m+N-4,c=p-x;if(m>c||c<N+4||m+2*N>p)continue;bool noF=(m-N+1)*(c-N+1)<=(N-1)*(N-3),F=minb2(N*(m-1),x)<=(N-1)*b2(N)&&c>m;if(noF||F)live|=1<<(m-N);}return live;}
bool env24(int y,int L,int r,int cap,int *pre){int half=p/2,base=max(0,2*y-p),ss=min(y,p-y),q=max(L,base),ps=0;pre[0]=0;if(b2(y)<r*q+(half-r)*base)return false;for(int i=1;i<=r;i++){ps+=base+max(0,ss-i);pre[i]=min({ps,b2(y)-(r-i)*q-(half-r)*base,i*cap})-i*L;if(pre[i]<0)return false;}return true;}
int weighted24(int *pre,int *w,int r,bool pairs=false){int z=0;for(int i=0;i<r;i++)z+=(pre[i+1]-pre[i])*(pairs?b2(w[i]):w[i]);return z;}
int shapeFilter(const int *cnt,int live){
 int ds[P],r=0,w[P],idx[P];for(int d=1;d<=p/2;d++)if(cnt[d])ds[r++]=d;
 sort(ds,ds+r,[&](int a,int b){return cnt[a]>cnt[b];});for(int i=0;i<r;i++)w[i]=cnt[ds[i]],idx[ds[i]]=i;
 bool in[P]={};for(int i=0;i<N;i++)in[b[i]]=true;
 uint32_t nb[32]={};int deg[32]={};assert(r<=23);
 for(int i=0;i<r;i++){
  int t[N],nt=0;for(int j=0;j<N;j++)if(in[(b[j]+ds[i])%p])t[nt++]=b[j];assert(nt==w[i]);
  for(int j=0;j<nt;j++)for(int k=0;k<j;k++)nb[i]|=1u<<idx[cls(t[j]-t[k])];deg[i]=__builtin_popcount(nb[i]);
 }
 for(int m=N;m<=2*N-4;m++)if(live>>(m-N)&1){
  int x=m+N-4,c=p-x,LA=m-N+2,LX=m-2,H=N-4,baseA=max(0,2*m-p),baseX=max(0,2*x-p);
  bool noF=(m-N+1)*(c-N+1)<=(N-1)*(N-3);
  int KA=b2(m)-r*LA-(p/2-r)*baseA,KX=b2(x)-r*LX-(p/2-r)*baseX,up[32],vp[32];
  int reqA=minb2(N*(m-1),x)+minb2(N,c)-LA*b2(N),reqX=minb2(N*(m-1),m)+minb2(N*(N-3),p-m)-LX*b2(N);
  auto reject=[&](){live&=~(1<<(m-N));};
  if(KA<0||KX<0||!env24(m,LA,r,noF?m-1:N-1,up)||!env24(x,LX,r,noF?x-1:2*N-5,vp)){reject();continue;}
  if(weighted24(up,w,r)<reqA||weighted24(vp,w,r)<reqX){reject();continue;}
  int pairmass=0;for(int i=0;i<r;i++)pairmass+=b2(w[i]);if(weighted24(up,w,r,true)+weighted24(vp,w,r,true)<H*pairmass){reject();continue;}
  int lo[32],lv[32],hi[32],hv[32];for(int i=0;i<r;i++){
   lo[i]=max({costf(w[i]),baseA-LA,deg[i]?H-vp[deg[i]]/deg[i]:0});lv[i]=max({costf(w[i]),baseX-LX,deg[i]?H-up[deg[i]]/deg[i]:0});hi[i]=up[1];hv[i]=vp[1];
  }
  bool ch=true,ok=true;int sa=0,sx=0;
  while(ch&&ok){ch=false;sa=accumulate(lo,lo+r,0);sx=accumulate(lv,lv+r,0);if(sa>KA||sx>KX){ok=false;break;}
   for(int i=0;i<r;i++){hi[i]=min(hi[i],KA-sa+lo[i]);hv[i]=min(hv[i],KX-sx+lv[i]);}
   for(int i=0;i<r;i++){
    uint32_t q=nb[i];while(q){int j=__builtin_ctz(q);q&=q-1;int a=H-hv[j],v=H-hi[j];if(lo[i]<a)lo[i]=a,ch=true;if(lv[i]<v)lv[i]=v,ch=true;}
    if(lo[i]>hi[i]||lv[i]>hv[i]){ok=false;break;}
   }
  }
  if(!ok){reject();continue;}
  int ea=0,ex=0,ba=KA-sa,bx=KX-sx;for(int i=0;i<r;i++){
   int a=min(ba,hi[i]-lo[i]),v=min(bx,hv[i]-lv[i]);ea+=(lo[i]+a)*w[i];ex+=(lv[i]+v)*w[i];ba-=a;bx-=v;
  }
  if(ea<reqA||ex<reqX){reject();continue;}
  for(int i=0;i<r;i++){lowsA[m-N][ds[i]]=lo[i];lowsX[m-N][ds[i]]=lv[i];}
 }
 return live;
}
