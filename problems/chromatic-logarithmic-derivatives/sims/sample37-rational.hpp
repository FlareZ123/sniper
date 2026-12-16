// Agent37: sample-conditioned residual corrections and exact sparse Newton support.
// Included after Agent48's getmat and before Worker. No floating sign decisions.
struct Sample37{Vec x;array<uint8_t,K> sums;vector<pair<uint16_t,uint8_t>> weights;};
array<vector<Sample37>,6> sample37_cache;
const vector<Sample37>& sample37_vectors(int k){
 auto&out=sample37_cache[k];if(!out.empty())return out;Vec x{};
 auto rec=[&](auto&&self,int i,int left)->void{
  if(i==B){if(left)return;Sample37 a{};a.x=x;int ss[K];sums(x,ss);for(int m=0;m<K;m++)a.sums[m]=ss[m];array<int,6*K> w{};
   auto sub=[&](auto&&go,int j,int s,int mask,int weight)->void{if(j==B){w[s*K+mask]+=weight;return;}for(int h=0;h<=x[j];h++)go(go,j+1,s+h,mask|(h?1<<j:0),weight*int(choose[x[j]][h]));};
   sub(sub,0,0,0,1);for(int j=0;j<6*K;j++)if(w[j]){assert(w[j]<=32);a.weights.push_back({uint16_t(j),uint8_t(w[j])});}out.push_back(move(a));return;
  }
  for(int t=0;t<=left;t++){x[i]=t;self(self,i+1,left-t);}
 };rec(rec,0,k);return out;
}
struct Bounds37{array<int,K>L,H;bool empty=false;};
Bounds37 bounds37(const Range&R,int S,const vector<pair<int,int>>&caps){
 Bounds37 z;int lo[K],hi[K];sums(R.lo,lo);sums(R.hi,hi);for(int m=0;m<K;m++){z.L[m]=max(lo[m],S-hi[ALL^m]);z.H[m]=min(hi[m],S-lo[ALL^m]);}
 // x(B) <= c_A - x(A\B) + x(B\A). All operations preserve necessary bounds.
 for(int it=0;it<2;it++){for(auto [a,c]:caps)for(int m=0;m<K;m++)z.H[m]=min(z.H[m],c-z.L[a&~m]+z.H[m&~a]);for(int m=0;m<K;m++){z.L[m]=max(z.L[m],S-z.H[ALL^m]);z.H[m]=min(z.H[m],S-z.L[ALL^m]);if(z.L[m]>z.H[m]){z.empty=true;return z;}}}
 return z;
}
Z sample37_bound(const Pots&P,const Range&R,int S,const vector<pair<int,int>>&caps,int k,bool conditional=true,bool sparse=true){
 int n=S-sm(R.lo),nn=sm(R.hi)-S;bool rev=nn<n;if(rev)n=nn;if(n<k||k<2||k>5)return INF;
 int offset[K];sums(rev?R.hi:R.lo,offset);Vec cap;for(int i=0;i<B;i++)cap[i]=R.hi[i]-R.lo[i];I den=choose[n][k];assert(den>0);
 Bounds37 b=bounds37(R,S,caps);if(b.empty)return -INF;
 array<Z,6*K>D{};array<array<Z,6>,K/2> cf{};vector<array<int,3>> checks;Z cst=0;
 for(int i=0;i<K/2;i++){
  auto&p=P[i];int m=p.m,o=offset[m];int L=rev?o-b.H[m]:b.L[m]-o,H=rev?o-b.L[m]:b.H[m]-o;
  assert(L>=0&&H<=n&&L<=H);auto F=[&](int s){int j=rev?o-s:o+s;assert(p.l<=j&&j<=p.h);return p.f[j];};
  int low=max(0,L-(n-k)),high=min(k,H);if(low>0||high<k)checks.push_back({m,low,high});
  if(L==H){cst+=Z(F(L))*den;continue;}
  auto&A=getmat(n,L,H,k);if(!A.ok)return INF;I v[6]{};
  for(int j=0;j<=k;j++){long double t=0;for(int h=0;h<=A.deg;h++)t+=A.a[j][h]*F(A.nodes[h]);if(!isfinite(t)||fabsl(t)>ldexpl(1.L,60))return INF;v[j]=llroundl(t);}
  Z res[56],mx=-INF;
  for(int s=L;s<=H;s++){Z u=0;for(int j=0;j<=k;j++)u+=(Z)choose[s][j]*choose[n-s][k-j]*v[j];res[s]=Z(F(s))*den-u;mx=max(mx,res[s]);}
  array<Z,6> diff{};
  for(int j=0;j<=k;j++){
   if(j<low||j>high){cf[i][j]=diff[j]=0;continue;}
   Z shift=mx;if(conditional){shift=-INF;for(int s=max(L,j);s<=min(H,n-k+j);s++)shift=max(shift,res[s]);assert(shift!=-INF);}
   cf[i][j]=diff[j]=Z(v[j])*den+shift;
  }
  if(sparse)for(int s=0;s<=k;s++){
   Z delta=diff[0];for(int u=m;;u=(u-1)&m){if(pc(u)<=s)D[s*K+u]+=delta;if(!u)break;}
   for(int j=0;j<k-s;j++)diff[j]=diff[j+1]-diff[j];
  }
 }
 Z best=-INF;
 for(auto&a:sample37_vectors(k)){
  bool ok=true;for(int i=0;i<B;i++)if(a.x[i]>cap[i]){ok=false;break;}if(!ok)continue;
  for(auto q:checks)if(a.sums[q[0]]<q[1]||a.sums[q[0]]>q[2]){ok=false;break;}if(!ok)continue;
  Z v=cst;
  if(sparse){for(auto [j,w]:a.weights)v+=D[j]*w;}
  else for(int i=0;i<K/2;i++)v+=cf[i][a.sums[P[i].m]];
  best=max(best,v);
 }
 return best==-INF?-INF:ceildiv(best,den);
}
// Coarsen only the proposed pivot; exact interval tests still use that pivot.
// Cache the exact integer monomial tangent table (not an approximate sign).
const array<I,56>& table37(int p,int a,int t,int M){
 static unordered_map<uint64_t,array<I,56>> cache;
 uint64_t key=uint64_t(p)|(uint64_t(a)<<13)|(uint64_t(t)<<26)|(uint64_t(M)<<40);
 auto it=cache.find(key);if(it!=cache.end())return it->second;
 if(cache.size()>=30000)cache.clear();
 array<I,56>F;Z q=Q,z=p,dt=Q-p,aa=Q-a,tt=T,den=q*q*tt*tt*aa*aa;
 for(int e=0;e<=55;e++){Z A=dt*(e*tt-t)+5*z*tt;Z num=(5*q*q*tt*tt+A*A+dt*dt*tt*tt*(e-M))*aa*aa-dt*dt*tt*tt*q*q;assert(num<3100*den&&num>-3100*den);F[e]=narrow(num*PW[p][e]/den);}
 return cache.emplace(key,F).first->second;
}
