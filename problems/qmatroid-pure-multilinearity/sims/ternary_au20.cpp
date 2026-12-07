// Independent exact verification of the F_3 balanced AU(3,6) field spectrum.
// C++17: g++ -O3 -std=c++17 ternary_au20.cpp -o ternary_au20
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
constexpr int K=729, K2=K*K;
int p3[13];
using A=uint16_t;
A plus3[K][K], prod[K][K], neg3[K], inv3[K], tr3[K];
int add(int a,int b){return plus3[a][b];}
int mul(int a,int b){return prod[a][b];}
int neg(int a){return neg3[a];}
int sub(int a,int b){return add(a,neg(b));}
int digit(int a,int i){return a/p3[i]%3;}
void init(){
  p3[0]=1;for(int i=1;i<=12;++i)p3[i]=3*p3[i-1];
  // Direct convolution, then t^6 = 1+2t in F3[t]/(t^6+t+2).
  for(int a=0;a<K;++a)for(int b=0;b<K;++b){
    int s=0;for(int i=0;i<6;++i)s+=(digit(a,i)+digit(b,i))%3*p3[i];plus3[a][b]=s;
    int c[11]={};for(int i=0;i<6;++i)for(int j=0;j<6;++j)c[i+j]+=digit(a,i)*digit(b,j);
    for(int i=10;i>=6;--i){int u=c[i]%3;c[i-6]+=u;c[i-5]+=2*u;}
    s=0;for(int i=0;i<6;++i)s+=c[i]%3*p3[i];prod[a][b]=s;
  }
  for(int a=0;a<K;++a)neg3[a]=add(a,a);
  for(int a=1;a<K;++a){int count=0;for(int b=1;b<K;++b)if(mul(a,b)==1){inv3[a]=b;++count;}assert(count==1);}
  for(int a=0;a<K;++a){int u=a,s=0;for(int i=0;i<6;++i){s=add(s,u);u=mul(mul(u,u),u);}assert(s<3);tr3[a]=s;}
  // Nondegeneracy of trace, explicit check independent of the usual theorem.
  for(int a=1;a<K;++a){bool ok=false;for(int i=0;i<6;++i)ok|=tr3[mul(a,p3[i])]!=0;assert(ok);}
}
int vadd(int a,int b){return add(a%K,b%K)+K*add(a/K,b/K);}
int vneg(int a){return neg(a%K)+K*neg(a/K);}
int vsub(int a,int b){return vadd(a,vneg(b));}
int vscale(int s,int a){return mul(s,a%K)+K*mul(s,a/K);}
// A row-reduced F3 subspace of F3^n, encoded in base 3.
int coeffAdd(int a,int b,int n){return n<=6?add(a,b):vadd(a,b);}
int coeffScale(int s,int a,int n){assert(s<3);return s==0?0:s==1?a:n<=6?neg(a):vneg(a);}
struct Rref {
  int n; vector<int> row;
  explicit Rref(int n):n(n),row(n,0){}
  int reduce(int a)const{for(int j=0;j<n;++j)if(row[j]&&digit(a,j))a=coeffAdd(a,coeffScale(3-digit(a,j),row[j],n),n);return a;}
  bool insert(int a){a=reduce(a);if(!a)return false;int j=0;while(!digit(a,j))++j;
    a=coeffScale(digit(a,j),a,n);assert(digit(a,j)==1&&!row[j]);
    for(int k=0;k<n;++k)if(row[k]&&digit(row[k],j))row[k]=coeffAdd(row[k],coeffScale(3-digit(row[k],j),a,n),n);
    row[j]=a;return true;
  }
  int rank()const{return count_if(row.begin(),row.end(),[](int a){return a!=0;});}
  vector<int> basis()const{vector<int> b;for(int a:row)if(a)b.push_back(a);return b;}
  vector<int> elements()const{vector<int> s{0};for(int a:basis()){int len=s.size();for(int j=1;j<=2;++j)for(int i=0;i<len;++i)s.push_back(coeffAdd(s[i],coeffScale(j,a,n),n));}return s;}
};
// Complement coordinates are packed in the free coordinate order. The projection
// is precomputed as the sum of its restrictions to the two field coordinates.
struct Quot {
  Rref w; vector<int> freepos,low,high;
  Quot(int n,const vector<int>& b):w(n),low(K),high(K){for(int a:b)w.insert(a);for(int j=0;j<n;++j)if(!w.row[j])freepos.push_back(j);for(int a=0;a<K;++a){low[a]=pack(w.reduce(a));high[a]=pack(w.reduce(a*K));}}
  int pack(int a)const{int s=0;for(int j=0;j<(int)freepos.size();++j)s+=digit(a,freepos[j])*p3[j];return s;}
  int unpack(int a)const{int s=0;for(int j=0;j<(int)freepos.size();++j)s+=digit(a,j)*p3[freepos[j]];return s;}
  int project(int a)const{return coeffAdd(low[a%K],high[a/K],freepos.size());}
  int size()const{return p3[freepos.size()];}
};
// Enumerate ONLY spaces containing 1: the rest are scalar-equivalent to one.
// These are liftings of two-subspaces in F3^5, with zero constant digit.
vector<vector<int>> orbitRepresentatives(){
  set<vector<int>> done;vector<vector<int>> reps;int normalized=0;
  for(int i=1;i<6;++i)for(int j=i+1;j<6;++j){vector<pair<int,int>> free;
    for(int a=i+1;a<6;++a)if(a!=j)free.push_back({0,a});
    for(int a=j+1;a<6;++a)free.push_back({1,a});
    for(int z=0;z<p3[free.size()];++z){int a=p3[i],b=p3[j];for(int h=0;h<(int)free.size();++h)(free[h].first?b:a)+=digit(z,h)*p3[free[h].second];
      vector<int> key{1,a,b};++normalized;if(done.count(key))continue;
      reps.push_back(key);Rref t(6);for(int v:key)t.insert(v);
      // A scalar multiple of T contains 1 iff the inverse scalar belongs to T.
      size_t before=done.size();for(int x:t.elements())if(x){Rref u(6);for(int v:key)u.insert(mul(inv3[x],v));auto ub=u.basis();assert(ub[0]==1);done.insert(ub);}
      assert(done.size()-before==1||done.size()-before==13);
    }
  }
  assert(normalized==1210&&done.size()==1210&&reps.size()==94);return reps;
}
vector<int> dualRep(const vector<int>& t){
  vector<int> p;for(int x=1;x<K;++x){bool ok=true;for(int v:t)ok&=tr3[mul(x,v)]==0;if(ok)p.push_back(x);}
  assert(p.size()==26);Rref u(6);for(int x:p)u.insert(mul(inv3[p.front()],x));auto b=u.basis();assert(b.size()==3&&b[0]==1);return b;
}
using B=array<int,3>;
struct BP{B a,b;};
vector<BP> bottomPlanes(){
  // Kernels of all 13 projective linear forms, independently from RREF pivot enumeration.
  vector<BP> out;for(int j=0;j<3;++j)for(int z=0;z<p3[2-j];++z){B f{};f[j]=1;for(int i=j+1;i<3;++i)f[i]=digit(z,i-j-1);vector<B> b;
    for(int i=0;i<3;++i)if(i!=j){B v{};v[i]=1;v[j]=(3-f[i])%3;b.push_back(v);}out.push_back({b[0],b[1]});
  }assert(out.size()==13);return out;
}
int eval(B a,const vector<int>& p){int s=0;for(int i=0;i<3;++i)s=add(s,mul(a[i],p[i]));return s;}
struct Pred{vector<A> l,r;vector<uint8_t> good;int count=0;int L,M;};
Pred makePred(const BP& bp,const vector<int>& p,const vector<int>& sb,const vector<int>& lines,const vector<int>& reps){
  int a=eval(bp.a,p), b=eval(bp.b,p);assert(a&&b);int r=mul(b,inv3[a]);assert(r>=3);
  int L=sub(bp.b[1],mul(r,bp.a[1])), M=sub(bp.b[2],mul(r,bp.a[2]));assert(L||M);
  vector<int> wb=sb;for(int s:sb)wb.push_back(vscale(r,s));Quot Q(12,wb);assert(Q.w.rank()==6&&Q.size()==K);
  Pred out;out.L=L;out.M=M;out.good.assign(K,1);
  // A forbidden lift is a member of W+Kx. Project Kx into the quotient, then
  // mark its entire F3-linear span. No determinants or author-style coset fill.
  for(int x:lines){Rref a(6);for(int j=0;j<6;++j)a.insert(Q.project(vscale(p3[j],x)));assert(a.rank()<=4);for(int v:a.elements())out.good[v]=0;}
  out.count=count(out.good.begin(),out.good.end(),1);out.l.resize(reps.size());out.r.resize(reps.size());
  for(int i=0;i<(int)reps.size();++i){out.l[i]=Q.project(vscale(L,reps[i]));out.r[i]=Q.project(vscale(M,reps[i]));}
  return out;
}
// Precompute the images of every K-line in K^2/S. This eliminates the third
// graph shift by exact membership rather than a triple determinant loop.
struct GraphTest{
  const Quot& Q;const vector<int>& S;int u,v;vector<vector<uint64_t>> line;
  GraphTest(const Quot& Q,const vector<int>& S,int u,int v):Q(Q),S(S),u(u),v(v),line(K+1,vector<uint64_t>((Q.size()+63)/64)){
    for(int m=0;m<=K;++m)for(int z=0;z<K;++z){int a=m==K?z*K:z+K*mul(m,z);int b=Q.project(a);line[m][b/64]|=1ULL<<(b%64);}
  }
  bool collision(int c,int d)const{
    for(int x:S){int a=vsub(c,vscale(u,x)), b=Q.project(vsub(d,vscale(v,x)));
      for(int y:S){int z=vadd(a,y);if(!z)return true;int slope=z%K?mul(z/K,inv3[z%K]):K;if((line[slope][b/64]>>(b%64))&1)return true;}
    }return false;
  }
};
int main(){init();auto orbits=orbitRepresentatives();auto bp=bottomPlanes();uint64_t total=0,local=0,wins=0;int subfield=0;
  for(const auto& t:orbits){auto p=dualRep(t);vector<int> sb{1,K,t[1]+K*t[2]};Quot Q(12,sb);assert(Q.w.rank()==3&&Q.size()==19683);
    auto S=Q.w.elements();vector<int> X;for(int x:S)if(x&&x<vneg(x))X.push_back(x);assert(X.size()==13);
    vector<int> reps;for(int i=0;i<Q.size();++i){int r=Q.unpack(i);assert(Q.project(r)==i);reps.push_back(r);}
    vector<Pred> ps;for(auto b:bp)ps.push_back(makePred(b,p,sb,X,reps));int ci=-1,di=-1;for(int i=0;i<13;++i){if(!ps[i].M)ci=i;if(!ps[i].L)di=i;}assert(ci>=0&&di>=0&&ci!=di);
    vector<int> C,D,order;for(int i=0;i<Q.size();++i){if(ps[ci].good[ps[ci].l[i]])C.push_back(i);if(ps[di].good[ps[di].r[i]])D.push_back(i);}for(int i=0;i<13;++i)if(i!=ci&&i!=di)order.push_back(i);sort(order.begin(),order.end(),[&](int a,int b){return ps[a].count<ps[b].count;});
    GraphTest graph(Q,S,p[1],p[2]);uint64_t n=uint64_t(C.size())*D.size(),surv=0,ok=0;
    for(int i:C)for(int j:D){bool yes=true;for(int k:order){const auto& a=ps[k];if(!a.good[add(a.l[i],a.r[j])]){yes=false;break;}}if(!yes)continue;++surv;if(!graph.collision(reps[i],reps[j])){++ok;cout<<"WITNESS "<<t[1]<<' '<<t[2]<<' '<<reps[i]<<' '<<reps[j]<<endl;}}
    Rref T(6);for(int a:t)T.insert(a);bool sf=true;for(int a:t)for(int b:t)sf&=T.reduce(mul(a,b))==0;if(sf)++subfield;
    total+=n;local+=surv;wins+=ok;cout<<"T "<<t[1]<<' '<<t[2]<<" P "<<p[1]<<' '<<p[2]<<" subfield "<<sf<<" pairs "<<n<<" local "<<surv<<" wins "<<ok<<endl;
  }
  assert(subfield==1);cout<<"TOTAL orbits "<<orbits.size()<<" pairs "<<total<<" local "<<local<<" wins "<<wins<<endl;assert(!wins);
}
