// Exact cubic-subfield-line exclusion, equal heights four, degree nine.
// g++ -O3 -march=native -std=c++17 cubic_line.cpp -o cubic_line
// ./cubic_line q [t1|t2] [case index low] [case index high] [r2 low] [r2 high]
// t2 reads the exact t1 triples on stdin. All element codes are base-q.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <array>
#include <map>
#include <vector>
using namespace std;
using u32=uint32_t; using u64=uint64_t;
int gcd(int a,int b){return b?gcd(b,a%b):abs(a);}
struct Base {
 int q,p,n,mod; vector<int> A,M,N,I;
 Base(int q):q(q),p(q),n(1),mod(0),A(q*q),M(q*q),N(q),I(q) {
  for(int d=2;d*d<=q;d++)if(q%d==0){p=d;break;}
  int t=q; n=0;while(t%p==0){t/=p;n++;}assert(t==1&&q<=32);
  for(int f=1;f<q;f++) { // monic polynomial T^n+f, choose irreducible by trial division
   bool ok=true;int dmax=1;for(int d=1;2*d<=n;d++){dmax*=p;for(int g=dmax;g<2*dmax;g++){vector<int> a(n+1);int h=f;for(int j=0;j<n;j++){a[j]=h%p;h/=p;}a[n]=1;for(int j=n;j>=d;j--){int v=a[j];int gg=g;for(int k=0;k<=d;k++){a[j-d+k]=(a[j-d+k]-v*(gg%p)+p*p)%p;gg/=p;}}bool zero=true;for(int j=0;j<d;j++)zero&=a[j]==0;if(zero)ok=false;}}
   if(ok){mod=f;break;}
  }
  assert(mod);vector<int> coeff(n);int h=mod;for(int j=0;j<n;j++){coeff[j]=h%p;h/=p;}
  for(int a=0;a<q;a++)for(int b=0;b<q;b++) {int x=a,y=b,z=0,m=1;vector<int> v(n),w(n),r(2*n-1);for(int j=0;j<n;j++){v[j]=x%p;w[j]=y%p;z+=((v[j]+w[j])%p)*m;m*=p;x/=p;y/=p;}A[a*q+b]=z;
   for(int i=0;i<n;i++)for(int j=0;j<n;j++)r[i+j]=(r[i+j]+v[i]*w[j])%p;for(int i=2*n-2;i>=n;i--)for(int j=0;j<n;j++)r[i-n+j]=(r[i-n+j]-r[i]*coeff[j]+p*p)%p;z=0;m=1;for(int i=0;i<n;i++){z+=r[i]*m;m*=p;}M[a*q+b]=z;if(A[a*q+b]==0)N[a]=b;if(M[a*q+b]==1)I[a]=b;
  }
  for(int a=1;a<q;a++)assert(I[a]&&M[a*q+I[a]]==1);cerr<<"base p="<<p<<" n="<<n<<" mod="<<mod<<"\n";
 }
 int add(int a,int b)const{return A[a*q+b];}int mul(int a,int b)const{return M[a*q+b];}int neg(int a)const{return N[a];}int sub(int a,int b)const{return add(a,neg(b));}
};
struct E {
 int q,Q,a=0,b=0,c=0; Base F; vector<int> lo,hi,negE,logE,expE,inv,fr,fr2,norm,tr,pts;vector<uint16_t> ar;
 E(int q):q(q),Q(q*q*q),F(q),lo(Q),hi(Q),negE(Q),logE(Q,-1),inv(Q),fr(Q),fr2(Q),norm(Q),tr(Q),ar(q*q*q*q){
  bool found=false;for(int cc=1;cc<q&&!found;cc++)for(int bb=0;bb<q&&!found;bb++)for(int aa=0;aa<q&&!found;aa++){bool root=false;for(int x=0;x<q;x++)if(F.add(F.add(F.mul(F.mul(x,x),F.add(x,aa)),F.mul(bb,x)),cc)==0)root=true;if(!root){a=aa;b=bb;c=cc;found=true;}}assert(found);cerr<<"extension T^3+"<<a<<"T^2+"<<b<<"T+"<<c<<"\n";
  for(int i=0;i<q*q;i++)for(int j=0;j<q*q;j++)ar[i*q*q+j]=F.add(i%q,j%q)+q*F.add(i/q,j/q);
  for(int x=0;x<Q;x++){lo[x]=x%q;hi[x]=x/q;negE[x]=F.neg(x%q)+q*F.neg(x/q%q)+q*q*F.neg(x/(q*q));}
  for(int g=2;g<Q;g++){int x=1;vector<int>s;do{s.push_back(x);x=rawmul(x,g);}while(x!=1);if((int)s.size()==Q-1){expE=move(s);break;}}assert((int)expE.size()==Q-1);for(int i=0;i<Q-1;i++){assert(logE[expE[i]]==-1);logE[expE[i]]=i;}expE.resize(2*(Q-1));for(int i=0;i<Q-1;i++)expE[i+Q-1]=expE[i];
  for(int x=0;x<Q;x++){if(x)inv[x]=expE[(Q-1)-logE[x]];fr[x]=pow(x,q);fr2[x]=pow(x,q*q);norm[x]=mul(mul(x,fr[x]),fr2[x]);tr[x]=add(add(x,fr[x]),fr2[x]);assert(norm[x]<q&&tr[x]<q);if(x){int y=x;while(y%q==0)y/=q;if(y%q==1)pts.push_back(x);}}assert((int)pts.size()==q*q+q+1);cerr<<"primitive="<<expE[1]<<"\n";
 }
 int add(int x,int y)const{return F.A[lo[x]*q+lo[y]]+q*ar[hi[x]*q*q+hi[y]];}int neg(int x)const{return negE[x];}int sub(int x,int y)const{return add(x,neg(y));}
 int rawmul(int x,int y)const{int v[3]={x%q,x/q%q,x/(q*q)},w[3]={y%q,y/q%q,y/(q*q)},z[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)z[i+j]=F.add(z[i+j],F.mul(v[i],w[j]));for(int i=4;i>=3;i--){int t=z[i];z[i-3]=F.sub(z[i-3],F.mul(t,c));z[i-2]=F.sub(z[i-2],F.mul(t,b));z[i-1]=F.sub(z[i-1],F.mul(t,a));}return z[0]+q*z[1]+q*q*z[2];}
 int mul(int x,int y)const{return !x||!y?0:expE[logE[x]+logE[y]];}int pow(int x,int n)const{return x?expE[(u64(logE[x])*n)%(Q-1)]:n?0:1;}
 // Translate a mask of low digits by a base-field element s.
 u32 shift(u32 m,int s)const{if(!s)return m;if(F.p==q)return ((m<<s)|(m>>(q-s)))&((u64(1)<<q)-1);if(F.p==2){if(s&1)m=((m&0x55555555u)<<1)|((m&0xaaaaaaaau)>>1);if(s&2)m=((m&0x33333333u)<<2)|((m&0xccccccccu)>>2);if(s&4)m=((m&0x0f0f0f0fu)<<4)|((m&0xf0f0f0f0u)>>4);if(s&8)m=((m&0x00ff00ffu)<<8)|((m&0xff00ff00u)>>8);if(s&16)m=(m<<16)|(m>>16);return m;}u32 out=0;while(m){int i=__builtin_ctz(m);m&=m-1;out|=1u<<F.add(i,s);}return out;}
};
void t1(E& e){int q=e.q,Q=e.Q,W=(Q+63)/64;size_t P=e.pts.size();vector<vector<u64>> masks(P*q,vector<u64>(W));for(size_t i=0;i<P;i++){int u=e.pts[i],t0=e.tr[u],t1=e.tr[e.mul(u,q)],t2=e.tr[e.mul(u,q*q)];for(int k=0;k<Q;k++){int t=e.F.add(e.F.add(e.F.mul(k%q,t0),e.F.mul(k/q%q,t1)),e.F.mul(k/(q*q),t2));masks[i*q+t][k/64]|=1ull<<(k%64);}}
 long graphs=0,survivors=0;vector<pair<int,int>> bs;for(int i=0;i<gcd(2-q,Q-1);i++)for(int c=0;c<Q;c++)if(e.norm[e.expE[i]]!=e.norm[c])bs.emplace_back(e.expE[i],c);for(int i=0;i<gcd(2-q*q,Q-1);i++)bs.emplace_back(0,e.expE[i]);
 for(auto [b,c]:bs){graphs++;int B=e.fr2[b],C=e.fr[c];vector<u64> live(W,~0ull);if(Q%64)live.back()=(1ull<<(Q%64))-1;for(size_t i=0;i<P;i++){int u=e.pts[i];int z=e.mul(e.add(e.mul(C,e.fr[u]),e.mul(B,e.fr2[u])),e.inv[u]);int t=e.neg(e.tr[e.mul(u,e.mul(z,z))]);bool any=false;for(int j=0;j<W;j++){live[j]&=~masks[i*q+t][j];any|=live[j]!=0;}if(!any)break;}
 for(int k=0;k<Q;k++)if((live[k/64]>>(k%64))&1){cout<<b<<" "<<c<<" "<<k<<"\n";survivors++;}}
 cerr<<"q="<<q<<" graphs="<<graphs<<" survivors="<<survivors<<"\n";
}
void t2(E& e,int argc,char**argv){int q=e.q,Q=e.Q,b,c,k;u64 total=0;int lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):1000000;int rlo=argc>5?atoi(argv[5]):0,rhi=argc>6?atoi(argv[6]):Q;
 vector<array<int,3>> input;map<array<int,3>,int> lookup;while(cin>>b>>c>>k){assert(lookup.emplace(array<int,3>{b,c,k},input.size()).second);input.push_back({b,c,k});}
 int nf=3*e.F.n,exb=((2-q)%(Q-1)+(Q-1))%(Q-1),exc=((2-q*q)%(Q-1)+(Q-1))%(Q-1);vector<vector<int>> frob(nf,vector<int>(Q));iota(frob[0].begin(),frob[0].end(),0);for(int j=1;j<nf;j++)for(int x=0;x<Q;x++)frob[j][x]=e.pow(frob[j-1][x],e.F.p);
 vector<int> hb(Q),hc(Q),hk(Q);for(int h=1;h<Q;h++){hb[h]=e.pow(h,exb);hc[h]=e.pow(h,exc);hk[h]=e.mul(h,h);}
 for(int id=0;id<(int)input.size();id++){if(id<lo||id>=hi)continue;auto v=input[id];b=v[0];c=v[1];k=v[2];vector<pair<int,int>> stab;int orbit=id;
  for(int j=0;j<nf;j++)for(int h=1;h<Q;h++){array<int,3> vv{e.mul(frob[j][b],hb[h]),e.mul(frob[j][c],hc[h]),e.mul(frob[j][k],hk[h])};if(vv==v)stab.emplace_back(j,h);auto it=lookup.find(vv);if(it!=lookup.end())orbit=min(orbit,it->second);}
  if(orbit<id){cerr<<"case="<<id<<" equivalent to="<<orbit<<"\n";continue;}assert(!stab.empty()); vector<int> w(Q),zs;vector<uint8_t> R(Q);for(int x=0;x<Q;x++)w[x]=e.add(e.add(e.mul(b,e.fr[x]),e.mul(c,e.fr2[x])),k);for(int y:e.pts){int z=e.mul(e.sub(w[y],k),e.inv[y]);assert(!R[z]);R[z]=true;zs.push_back(z);} // direct T1 check for all reported survivors
 for(int z:zs)for(int x=0;x<Q;x++)assert(e.add(e.sub(w[x],e.mul(x,z)),e.mul(z,z))!=0);
 int L=min(24,(int)zs.size());vector<int> chosen(L);for(int j=0;j<L;j++)chosen[j]=zs[j*zs.size()/L];vector<vector<int>> az(L,vector<int>(Q)),bz=az;for(int j=0;j<L;j++){int z=chosen[j];for(int x=0;x<Q;x++){bz[j][x]=e.sub(w[x],e.mul(x,z));az[j][x]=e.add(e.mul(w[x],x),e.mul(e.sub(w[x],e.mul(x,x)),z));}}
 vector<vector<uint8_t>> allowed(L,vector<uint8_t>(Q));vector<int> order(L);iota(order.begin(),order.end(),0);u64 prelim=0,survivors=0,checkedR2=0;
 // The subgroup fixing the normalized graph/k triple acts on cubic coefficients.
 for(int r2=rlo;r2<min(rhi,Q);r2++){bool rep=true;for(auto [j,h]:stab){if(e.mul(h,frob[j][r2])<r2){rep=false;break;}}if(!rep)continue;checkedR2++;
  vector<int> cnt(L);for(int j=0;j<L;j++){fill(allowed[j].begin(),allowed[j].end(),1);for(int x=0;x<Q;x++)allowed[j][e.add(az[j][x],e.mul(r2,bz[j][x]))]=0;cnt[j]=count(allowed[j].begin(),allowed[j].end(),1);}
  sort(order.begin(),order.end(),[&](int a,int b){return cnt[a]<cnt[b]||(cnt[a]==cnt[b]&&a<b);});if(cnt[order[0]]==0)continue;int z1=chosen[order[0]],z2=chosen[order[1]],iv=e.inv[e.sub(z2,z1)];
  vector<int> aa(L),bb(L),slope(L);vector<vector<u32>> rows(L,vector<u32>(q*q));for(int j=1;j<L;j++){int z=chosen[order[j]];aa[j]=e.mul(e.sub(z2,z),iv);bb[j]=e.mul(e.sub(z,z1),iv);slope[j]=e.mul(aa[j],e.inv[bb[j]]);for(int v=0;v<Q;v++)if(allowed[order[j]][e.mul(bb[j],v)])rows[j][v/q]|=1u<<(v%q);}
  vector<int> nonempty;for(int row=0;row<q*q;row++)if(rows[1][row])nonempty.push_back(row);int pack=min(7,L-1);
  for(int w1=0;w1<Q;w1++)if(allowed[order[0]][w1]){int ds[32],rot[32];const uint16_t* rr[32];for(int j=2;j<=pack;j++){ds[j]=e.mul(slope[j],w1);rot[j]=e.lo[e.neg(ds[j])];rr[j]=&e.ar[e.hi[ds[j]]*q*q];}int shiftA[32];for(int j=pack+1;j<L;j++)shiftA[j]=e.mul(aa[j],w1);
   for(int row:nonempty){u32 m=rows[1][row];for(int j=2;j<=pack&&m;j++)m&=e.shift(rows[j][rr[j][row]],rot[j]);while(m){int d=__builtin_ctz(m);m&=m-1;int w2=row*q+d;bool ok=true;for(int j=pack+1;j<L;j++)if(!allowed[order[j]][e.add(shiftA[j],e.mul(bb[j],w2))]){ok=false;break;}if(!ok)continue;prelim++;int r1=e.mul(e.sub(w1,w2),iv),r0=e.add(w1,e.mul(z1,r1));
    // Literal T2 (not merely the selected-z filters).
    for(int x=0;x<Q&&ok;x++){int D=e.sub(e.add(w[x],r1),e.mul(x,e.add(x,r2))),Lx=e.sub(e.mul(w[x],e.add(x,r2)),r0);if(D==0){if(Lx==0)ok=false;}else if(R[e.mul(e.neg(Lx),e.inv[D])])ok=false;}if(ok){survivors++;bool irr=true;for(int x=0;x<Q;x++)if(e.sub(e.mul(x,e.mul(x,x)),e.add(r0,e.add(e.mul(r1,x),e.mul(r2,e.mul(x,x)))))==0){irr=false;break;}cout<<b<<" "<<c<<" "<<k<<" | "<<r0<<" "<<r1<<" "<<r2<<" irr="<<irr<<"\n";}
   }}
  }
  if(checkedR2%256==0)cerr<<"case="<<id<<" r2="<<r2<<" checked="<<checkedR2<<" prelim="<<prelim<<" survivors="<<survivors<<"\n";
 }
 cerr<<"case="<<id<<" b,c,k="<<b<<","<<c<<","<<k<<" r2 reps="<<checkedR2<<" stabilizer="<<stab.size()<<" prelim="<<prelim<<" survivors="<<survivors<<"\n";total+=survivors;}
 cerr<<"total="<<total<<"\n";
}
int main(int argc,char**argv){int q=argc>1?atoi(argv[1]):11;E e(q);if(argc>2&&string(argv[2])=="t2")t2(e,argc,argv);else t1(e);}
