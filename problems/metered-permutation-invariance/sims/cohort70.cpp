// Agent70: projected cohort and exact classical prefix factorization.
// Reversed sites 0..n-1; L visible high-end sites; cap retains x>p.
#include <bits/stdc++.h>
using namespace std; using U=uint32_t; using V=uint64_t; using I=__uint128_t;
int n=20,t=10,L=10,s; U ALL; vector<int> tern; int p3;
int pc(U x){return __builtin_popcount(x);} int lo(U x){assert(x);return __builtin_ctz(x);} int hi(U x){assert(x);return 31-__builtin_clz(x);}
string dec(I x){if(!x)return"0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
V power(V a,int b){V x=1;while(b--)x*=a;return x;} V B(int n,int k){if(k<0||k>n)return 0;if(!k)return 1;return V(n+1-k)*power(n+1,k-1);} V binom(int n,int k){if(k<0||k>n)return 0;V x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
int first(U m){U v=ALL^m;return v?lo(v):L;}
int gap(U m,int z,int N){U v=((1u<<N)-1)^m;v&=~((1u<<(z+1))-1);return (v?lo(v):N)-z;}
int park(U m,int p){U v=(ALL^m)&((1u<<(p+1))-1);return v?hi(v):-1;}
U release(U m,int d){if(d<L){assert(m>>d&1);m^=1u<<d;}return m;}
U next(U m,int d,int z){m=release(m,d);if(z<L){assert(!(m>>z&1));m|=1u<<z;}return m;}
struct Cohort {
 int k,extra,y,c; bool upper; vector<V> mem;
 Cohort(int k_,int ex,int y_=-1,int c_=-1):k(k_),extra(ex),y(y_),c(c_),upper(y_>=0),mem(size_t(p3)*(k+1),UINT64_MAX){}
 template<class F> V row(U M,int d,F f){
  int outside=k-pc(M);assert(outside>=0&&outside<=n-L);int h0=outside==n-L?n:L, h1=L+outside;
  U vac=ALL^M; V a=0,b=0; if(vac){U zz=vac;while(zz&(zz-1)){int z=lo(zz);zz&=zz-1;int zz2=lo(zz);V v=f(next(M,d,z));a+=V(zz2-z)*v;}int z=lo(zz);V v=f(next(M,d,z));a+=V(h0-z)*v;b=V(h1-h0)*v;}
  V w=outside<n-L?f(next(M,d,L)):0;V v0=a+V(n-h0)*w,v1=a+b+V(n-h1)*w;return upper?max(v0,v1):min(v0,v1);
 }
 V base(U M){if(upper){return row(M,y,[&](U N){assert(!(N>>y&1));return V(max(0,min(c,first(N|(1u<<y))-1)-y+1));});}
  if(extra==0)return 1;
  auto one=[&](U N){int r=first(N);return V(n-(r<L?r:L+k-pc(N)));};
  if(extra==1)return one(M);
  V ans=UINT64_MAX;for(U dd=M;dd;dd&=dd-1)ans=min(ans,row(M,lo(dd),one));if(k>pc(M))ans=min(ans,row(M,L,one));return ans;
 }
 V solve(U M,U O,int o){assert((O&~M)==0&&o>=0&&o<=k-pc(M));if(y>=0)assert((M>>y&1)&&!(O>>y&1));size_t idx=size_t(tern[M]+tern[O])*(k+1)+o;V &out=mem[idx];if(out!=UINT64_MAX)return out;if(!(O||o))return out=base(M);
  V ans=upper?0:UINT64_MAX;auto upd=[&](V v){ans=upper?max(ans,v):min(ans,v);};
  for(U dd=O;dd;dd&=dd-1){int d=lo(dd);U O2=O^(1u<<d);upd(row(M,d,[&](U N){return solve(N,O2,o);}));}
  if(o)upd(row(M,L,[&](U N){return solve(N,O,o-1);}));
  return out=ans;
 }
 V full(U M){return solve(M,M,k-pc(M));}
};
struct Near{int len,j,N,u;U Q;vector<int> sites;vector<U> sub;vector<V> f;Near(U P,int b):len(L+b),j(pc(P)+b),N(n-len-(len<n)),u(s-j),Q(P|(((1u<<b)-1)<<L)){
  assert(u>=0&&u<=N);for(U q=Q;q;q&=q-1)sites.push_back(lo(q));sub.resize(1u<<j);f.resize(1u<<j);for(U x=1;x<(1u<<j);x++)sub[x]=sub[x&(x-1)]|(1u<<sites[lo(x)]);U all=(1u<<j)-1;f[all]=1;for(int x=all-1;x>=0;x--){for(U rr=all^x;rr;rr&=rr-1){int i=lo(rr);f[x]+=V(gap(sub[x],sites[i],len))*f[x|(1u<<i)];}}
 }
};
template<class F> void nearloop(U P,F fun){for(int b=0;b<=n-L;b++){int j=pc(P)+b,len=L+b,N=n-len-(len<n),u=s-j;if(u>=0&&u<=N)fun(Near(P,b));}}
int patpow(int r){int v=1;while(r--)v*=L+1;return v;}
void enum_prefix(const Near &a,int r,int i,U K,int distant,int pat,V wt,vector<V>& mass){if(i==r){int rest=a.j-pc(K);V c=binom(s-r,rest);mass[pat]+=wt*a.f[K]*c*B(a.N,a.u);return;}
 if(distant<a.u)enum_prefix(a,r,i+1,K,distant+1,pat*(L+1)+L,wt,mass);
 U avail=((1u<<a.j)-1)^K;for(U rr=avail;rr;rr&=rr-1){int z=lo(rr),p=a.sites[z];enum_prefix(a,r,i+1,K|(1u<<z),distant,pat*(L+1)+min(p,L),wt*gap(a.sub[K],p,a.len),mass);}}
V early(U A,U D,const vector<int>& x,int j,int k,Cohort& F){assert(t-pc(A)>=0&&t-pc(A)<=n-L&&s-pc(D)>=0&&s-pc(D)<=n-L);int da=x[j+1],dd=x[j];V v=0;
 if(j==k-1){for(int p=0;p<L;p++){int z=park(A,p),w=park(D,p);if(z>=0&&w<0)v+=F.full(next(A,da,z));}return v;}
 for(int p=0;p<L;p++){int z=park(A,p),w=park(D,p);if(z>=0&&w>=0)v+=early(next(A,da,z),next(D,dd,w),x,j+1,k,F);}
 int c=n-L-max(t-pc(A),s-pc(D));if(c>0)v+=V(c)*early(next(A,da,L),next(D,dd,L),x,j+1,k,F);return v;}
I forward(int k){int r=k+1,sz=patpow(r);I tot=0,pre=0;Cohort F(t,3-k);for(U P=0;P<=ALL;P++){if(pc(P)>s||s-pc(P)>n-L)continue;vector<V> mass(sz);nearloop(P,[&](const Near &a){enum_prefix(a,r,0,0,0,0,1,mass);});for(int pat=0;pat<sz;pat++)if(mass[pat]){pre+=mass[pat];vector<int>x(r);int z=pat;for(int j=r-1;j>=0;j--){x[j]=z%(L+1);z/=L+1;}tot+=I(mass[pat])*early(release(P,x[0]),P,x,0,k,F);}}assert(pre==B(n,s));return tot;}
I reverse_bound(bool capped){
 vector<vector<map<U,I>>> mass(t,vector<map<U,I>>(t));I pref=0;
 for(U P=0;P<=ALL;P++){if(pc(P)>s||s-pc(P)>n-L)continue;nearloop(P,[&](const Near&a){for(int i=0;i<a.j;i++){int x=a.sites[i];V w=a.f[1u<<i]*binom(s-1,a.j-1)*B(a.N,a.u);pref+=w;U v=((1u<<x)-1)&~a.Q;if(!v)continue;int y=hi(v);if(y>=t)continue;int c=capped?min(t-1,x-1):t-1;U M=P;if(x<L)M^=1u<<x;M|=1u<<y;mass[y][c][M]+=I(w)*gap(a.Q,x,a.len);}if(a.u)pref+=I(a.f[0])*binom(s-1,a.j)*B(a.N,a.u);});}
 assert(pref==B(n,s));I tot=0;
 for(int y=0;y<t;y++){I subtotal=0;for(int c=y;c<t;c++)if(!mass[y][c].empty()){Cohort F(s,0,y,c);for(auto [M,w]:mass[y][c])subtotal+=w*F.solve(M,M^(1u<<y),t-pc(M^(1u<<y)));}tot+=subtotal;cout<<"reverse y "<<y<<" "<<dec(subtotal)<<"\n"<<flush;}return tot;}
int main(int argc,char**argv){if(argc>1)n=atoi(argv[1]);if(argc>2)t=atoi(argv[2]);if(argc>3)L=atoi(argv[3]);int kmax=argc>4?atoi(argv[4]):3;string mode=argc>5?argv[5]:"both";bool cap=argc<=6||atoi(argv[6]);s=t+1;assert(n<=20&&t>=2&&t<=11&&t+1<n&&L>=t&&L<=min(n,14)&&kmax<=3&&kmax<=t);ALL=(1u<<L)-1;tern.resize(1u<<L);vector<int> pw(L);p3=1;for(int i=0;i<L;i++){pw[i]=p3;p3*=3;}for(U x=1;x<=ALL;x++)tern[x]=tern[x&(x-1)]+pw[lo(x)];I A=0,R=0;cout<<"n "<<n<<" t "<<t<<" L "<<L<<" cap "<<cap<<"\n"<<flush;if(mode!="upper"){for(int k=1;k<=kmax;k++){I v=forward(k);A+=v;cout<<"forward k "<<k<<" "<<dec(v)<<"\n"<<flush;}cout<<"forward total "<<dec(A)<<"\n"<<flush;}if(mode!="lower"){R=reverse_bound(cap);cout<<"reverse total "<<dec(R)<<"\n"<<flush;}if(mode=="both")cout<<"gap "<<(A>R?"PASS":"INCONCLUSIVE")<<" "<<dec(A>R?A-R:R-A)<<"\n";}
