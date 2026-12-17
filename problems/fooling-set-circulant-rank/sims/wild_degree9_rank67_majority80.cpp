// A necessary majority-triple test; no branching on remaining triples is needed.
#include "wild_degree9_rank67_common80.hpp"
#include <fstream>
#include <set>
using Mask=uint32_t;using Low=array<uint64_t,9>;using Lrow=array<uint64_t,9>;
int rankMask(const Vec&J,Mask m,int u){uint64_t a[27][9];int n=J.size(),s=0,r=0;for(int t=0;t<27;++t)if(m>>t&1){for(int j=0;j<n;++j)a[s][j]=z[t*J[j]*u%27];++s;}for(int j=0;j<n&&r<s;++j){int k=r;while(k<s&&!a[k][j])++k;if(k==s)continue;for(int l=j;l<n;++l)swap(a[k][l],a[r][l]);for(int i=r+1;i<s;++i){uint64_t x=a[i][j],y=a[r][j];if(!x)continue;for(int l=j+1;l<n;++l)a[i][l]=(P+a[i][l]*y%P-x*a[r][l]%P)%P;a[i][j]=0;}++r;}return r;}
struct Pattern{vector<Lrow>E;};
struct Group{array<int,5>t{};array<uint64_t,5>p{},q{};int offset=0;bool valid=false;};
struct Engine{
 Vec J;bool constant;vector<Pattern>patterns;vector<Group>groups;
 vector<Lrow> relations(Mask m){Basis a;int n=J.size();for(int t=0;t<27;++t)if(m>>t&1){Row v=row(J,t);v[n+t%9]=1;a=add(a,v,n+9);}int h=0;for(int i=0;i<n;++i)h+=a.used[i];if(h<n){int r=h;for(int u=2;u<27;++u)if(u%3)r=max(r,rankMask(J,m,u));if(r!=h)return {}; // no certified relation at this prime
 }vector<Lrow>E;for(int i=n;i<n+9;++i)if(a.used[i]){Lrow v{};for(int j=0;j<9;++j)v[j]=a.b[i][n+j];E.push_back(v);}return E;}
 Engine(Vec j,bool c):J(move(j)),constant(c){if(c)J.insert(J.begin(),0);
  for(int m=0;m<512;++m)if(__builtin_popcount((unsigned)m)==5){Vec ts;for(int t=0;t<9;++t)if(m>>t&1)ts.push_back(t);Group g;copy(ts.begin(),ts.end(),g.t.begin());g.offset=patterns.size();g.valid=!c;
   if(!c)for(int side=1;side<=2;++side){Vec F;for(int j:J)if(j%3==side)F.push_back(j);assert(F.size()==4);Basis a;for(int t=0;t<5;++t){Row v=row(F,ts[t]);v[4+t]=1;a=add(a,v,9);}int high=0;for(int k=0;k<4;++k)high+=a.used[k];if(high!=4){g.valid=false;continue;}int k=4;while(k<9&&!a.used[k])++k;assert(k<9);for(int t=0;t<5;++t)(side==1?g.p:g.q)[t]=a.b[k][4+t];}
   groups.push_back(g);for(int k=0;k<81;++k){Mask zeros=0;int x=k;for(int h=0;h<5;++h){int a=h?x%3:0;if(h)x/=3;for(int p=0;p<3;++p)if(p!=a)zeros|=1u<<(ts[h]+9*p);}patterns.push_back({relations(zeros)});}}
  assert(patterns.size()==10206);
 }
 bool ok(const Pattern&p,const Low&A){for(auto&a:p.E){uint64_t x=0;for(int t=0;t<9;++t)x+=a[t]*A[t];if(x%P)return false;}return true;}
 bool possible(const Low&A){uint64_t omega[3]={1,z[9],z[18]};
  for(auto&g:groups){if(!g.valid){for(int k=0;k<81;++k)if(ok(patterns[g.offset+k],A))return true;continue;}
   uint64_t x[5][3],y[5][3];for(int i=0;i<5;++i){uint64_t a=g.p[i]*A[g.t[i]]%P,b=g.q[i]*A[g.t[i]]%P;for(int k=0;k<3;++k){x[i][k]=a*omega[(3-k)%3]%P;y[i][k]=b*omega[k]%P;}}
   uint64_t left[9],right[9];for(int k=0;k<9;++k){int a=k%3,b=k/3;left[k]=((x[1][a]+x[2][b])%P)*P+(y[1][a]+y[2][b])%P;right[k]=((3*P-x[0][0]-x[3][a]-x[4][b])%P)*P+(3*P-y[0][0]-y[3][a]-y[4][b])%P;}
   for(int a=0;a<9;++a)for(int b=0;b<9;++b)if(left[a]==right[b]&&ok(patterns[g.offset+a+9*b],A))return true;
  }return false;
 }
};
Low norm(Low v){uint64_t a=1;for(auto x:v)if(x){a=powmod(x,P-2);break;}for(auto&x:v)x=x*a%P;return v;}
int main(int argc,char**argv){z[0]=1;for(int i=1;i<27;++i)z[i]=z[i-1]*rootQ%P;assert(z[26]*rootQ%P==1&&z[9]!=1);for(uint64_t d=2;d*d<=Q;++d)assert(Q%d);assert(argc>=2);ifstream in(argv[1]);assert(in);map<pair<Vec,bool>,Engine>eng;set<vector<uint64_t>>seen;long long cases=0,unique=0,affine=0;long long lo=argc>2?atoll(argv[2]):0,hi=argc>3?atoll(argv[3]):1000000000;assert(0<=lo&&lo<=hi);
 while(cases<hi){int d;if(!(in>>d))break;Vec J(8),L(7);for(int&t:J)in>>t;for(int&t:L)in>>t;assert(0<=d&&d<8);vector<array<uint64_t,8>>C(7);for(auto&a:C)for(int j=0;j<=d;++j)in>>a[j];assert(in);if(cases++<lo)continue;
  // When d=2, 0,+/-9 collapse to the single projected zero frequency.
  // Since d=d0+7-|projection| this forces d0=0, and all other lifts are unique.
  if(d){assert(d==2&&find(L.begin(),L.end(),9)!=L.end()&&find(L.begin(),L.end(),18)!=L.end());set<int>pr;for(int l:L)pr.insert(l%9);assert(pr.size()==5);++affine;}
  Low A{},B{};for(int k=0;k<7;++k)if(!d||L[k]%9){for(int h=0;h<d;++h)assert(!C[k][h]);for(int t=0;t<9;++t){int a=(1+3*t)*L[k]%27;A[t]=(A[t]+C[k][d]*z[a]%P)%P;B[t]=(B[t]+C[k][d]*z[(27-a)%27]%P)%P;}}
  // Test is invariant under side swap, simultaneous cyclic shift and separate nonzero rescaling.
  vector<uint64_t>key;for(int k=0;k<9;++k){Low a=norm(A),b=norm(B);vector<uint64_t>x;for(int t:J)x.push_back(t);x.push_back(d!=0);for(auto u:a)x.push_back(u);for(auto u:b)x.push_back(u);if(key.empty()||x<key)key=x;rotate(x.begin()+9,x.begin()+18,x.end());key=min(key,x);rotate(A.begin(),A.begin()+1,A.end());rotate(B.begin(),B.begin()+1,B.end());}if(!seen.insert(key).second)continue;++unique;
  auto k=make_pair(J,d!=0);auto it=eng.find(k);if(it==eng.end())it=eng.emplace(k,Engine(J,d!=0)).first;if(it->second.possible(A)||it->second.possible(B)){cerr<<"SURV "<<cases-1<<" d "<<d<<'\n';return 1;}
 }
 assert(in.eof()||cases==hi);cout<<"PASS majority: "<<lo<<" to "<<cases<<", unique "<<unique<<", affine "<<affine<<'\n';
}
