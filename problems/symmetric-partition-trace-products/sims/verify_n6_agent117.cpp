// Exact sparse Bernstein/mini-bucket verifier for the order-six theorem.
// Compile: g++ -std=c++17 -O3 verify_n6_agent117.cpp -o verify_n6_agent117
// Run: python verify_n6_cases117.py | ./verify_n6_agent117 100000 11
// Each accepted node uses integer coefficient bounds or exact cpp_rational.
#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using LL=long long; using Q=boost::multiprecision::cpp_rational;
constexpr LL S=1LL<<40,G=1LL<<24; int pw[17];
struct Factor{vector<int> v;vector<LL> lo,hi;};
using FS=vector<Factor>;
struct Box{array<LL,15> l{},h{};};
array<pair<int,int>,15> edges; vector<array<int,3>> triangles; vector<array<int,3>> perms;
struct Case{array<int,6>d;array<int,15>mask,w;};
struct Stats{long long nodes=0,mono=0,quad=0,quick=0,mb=0,exact=0;int depth=0;};
int pos(const vector<int>&v,int a){auto p=find(v.begin(),v.end(),a);return p==v.end()?-1:p-v.begin();}
vector<int> unionv(const vector<int>&a,const vector<int>&b){vector<int>c;set_union(a.begin(),a.end(),b.begin(),b.end(),back_inserter(c));return c;}
FS restrictv(const FS&f,int e,int z){FS r;for(auto &a:f){int k=pos(a.v,e);if(k<0){r.push_back(a);continue;} Factor b;b.v=a.v;b.v.erase(b.v.begin()+k);int st=pw[k],sz=a.hi.size()/3;b.lo.resize(sz);b.hi.resize(sz);for(int i=0;i<sz;i++){int j=(i/st)*st*3+(i%st)+z*st;b.lo[i]=a.lo[j];b.hi[i]=a.hi[j];}r.push_back(move(b));}return r;}
FS splitv(const FS&f,int e,int z){FS r=f;for(auto &a:r){int k=pos(a.v,e);if(k<0)continue;int st=pw[k],sz=a.hi.size();for(int i=0;i<sz;i+=3*st)for(int j=0;j<st;j++){
 int o=i+j;for(int u=0;u<2;u++){auto &v=u?a.hi:a.lo;LL x=v[o],y=v[o+st],w=v[o+2*st];LL round=u?3:0;LL l=(2*(x+y)+round)/4,m=(x+2*y+w+round)/4,h=(2*(y+w)+round)/4;if(z==0){v[o]=x;v[o+st]=l;v[o+2*st]=m;}else{v[o]=m;v[o+st]=h;v[o+2*st]=w;}}}}return r;}
// All triangle factors and unary factors are nonnegative on coefficients, as
// are their exact Bernstein subdivision coefficients. Thus floor via /4
// and ceil via (+3)/4 are valid for all bounds used here.
bool mono(FS &f,Box &b,Stats&st){bool any=false;while(1){bool fixed=false;for(int e=0;e<15;e++)if(b.l[e]!=b.h[e]){LL low[2]={},high[2]={};for(auto&a:f){int k=pos(a.v,e);if(k<0)continue;LL mn[2]={LLONG_MAX,LLONG_MAX},mx[2]={LLONG_MIN,LLONG_MIN};int s=pw[k];for(int i=0;i<(int)a.hi.size();i+=3*s)for(int j=0;j<s;j++)for(int t=0;t<2;t++){
 int x=i+j+t*s;mn[t]=min(mn[t],a.lo[x+s]-a.hi[x]);mx[t]=max(mx[t],a.hi[x+s]-a.lo[x]);}
 for(int t=0;t<2;t++){low[t]+=mn[t];high[t]+=mx[t];}}
 int z=-1;if(low[0]>=0&&low[1]>=0)z=2;else if(high[0]<=0&&high[1]<=0)z=0;if(z>=0){f=restrictv(f,e,z);if(z==2)b.l[e]=b.h[e];else b.h[e]=b.l[e];fixed=true;any=true;st.mono++;break;}}
 if(!fixed)break;}return any;}
struct VF{vector<int>v;vector<LL>a;};
VF eliminate(const vector<VF>&b,int e){vector<int>u;for(auto&f:b)u=unionv(u,f.v);u.erase(find(u.begin(),u.end(),e));VF r;r.v=u;int sz=pw[u.size()];r.a.resize(sz);int m=b.size();vector<vector<int>>steps(u.size(),vector<int>(m));vector<int>estr(m),off(m),dig(u.size());for(int j=0;j<m;j++){estr[j]=pw[pos(b[j].v,e)];for(int i=0;i<(int)u.size();i++){int p=pos(b[j].v,u[i]);if(p>=0)steps[i][j]=pw[p];}}
 for(int i=0;i<sz;i++){LL sums[3]={};for(int j=0;j<m;j++){int k=off[j],s=estr[j];sums[0]+=b[j].a[k];sums[1]+=b[j].a[k+s];sums[2]+=b[j].a[k+2*s];}r.a[i]=max({sums[0],sums[1],sums[2]});for(int k=0;k<(int)u.size();k++){dig[k]++;if(dig[k]<3){for(int j=0;j<m;j++)off[j]+=steps[k][j];break;}dig[k]=0;for(int j=0;j<m;j++)off[j]-=2*steps[k][j];}}
 return r;}
LL bound(const FS&f,int lim){vector<VF>vs;LL out=0;for(auto&a:f){if(a.v.empty())out+=a.hi[0];else vs.push_back({a.v,a.hi});}while(!vs.empty()){
 int e=-1,best=100;for(int i=0;i<15;i++){int u=0;bool found=false;for(auto&a:vs)if(pos(a.v,i)>=0){found=true;for(int j:a.v)u|=1<<j;}if(found&&__builtin_popcount((unsigned)u)<best){best=__builtin_popcount((unsigned)u);e=i;}}assert(e>=0);vector<VF>bucket,next;for(auto&a:vs){if(pos(a.v,e)>=0)bucket.push_back(move(a));else next.push_back(move(a));}sort(bucket.begin(),bucket.end(),[](auto&a,auto&b){return a.v.size()>b.v.size();});while(!bucket.empty()){vector<VF>g;vector<int>u=bucket[0].v;g.push_back(move(bucket[0]));bucket.erase(bucket.begin());for(int j=0;j<(int)bucket.size();){auto w=unionv(u,bucket[j].v);if((int)w.size()<=lim){u=move(w);g.push_back(move(bucket[j]));bucket.erase(bucket.begin()+j);}else j++;}auto a=eliminate(g,e);if(a.v.empty())out+=a.a[0];else next.push_back(move(a));}vs=move(next);}return out;}
// Exact rational quadratic bound. Cubic test uses the root slopes; boxes
// have positive widths for precisely the active variables.
vector<int> colors(int m){vector<int>r;for(int i=0;i<3;i++)if(m>>i&1)r.push_back(i);return r;}
array<int,3> slope(int m){array<int,3>r{};auto c=colors(m);if(c.size()==2){r[c[0]]=-1;r[c[1]]=1;}return r;}
Q absq(Q x){return x<0?-x:x;}
bool psd(vector<vector<Q>> A){while(A.size()){int n=A.size(),k=-1;for(int i=0;i<n;i++){if(A[i][i]<0)return false;if(A[i][i]>0&&k<0)k=i;}if(k<0){for(auto&a:A)for(auto&x:a)if(x!=0)return false;return true;}vector<vector<Q>>B;for(int i=0;i<n;i++)if(i!=k){vector<Q>row;for(int j=0;j<n;j++)if(j!=k)row.push_back(A[i][j]-A[i][k]*A[j][k]/A[k][k]);B.push_back(move(row));}A=move(B);}return true;}
bool solve(vector<vector<Q>> A,vector<Q>b,vector<Q>&x){int n=b.size(),k=0;for(int i=0;i<n;i++)A[i].push_back(b[i]);vector<int> piv;for(int j=0;j<n;j++){int u=k;while(u<n&&A[u][j]==0)u++;if(u==n)continue;swap(A[u],A[k]);Q p=A[k][j];for(int i=j;i<=n;i++)A[k][i]/=p;for(int i=0;i<n;i++)if(i!=k&&A[i][j]!=0){Q z=A[i][j];for(int h=j;h<=n;h++)A[i][h]-=z*A[k][h];}piv.push_back(j);k++;}for(int i=k;i<n;i++)if(A[i][n]!=0)return false;x.assign(n,0);for(int i=0;i<k;i++)x[piv[i]]=A[i][n];return true;}
bool quadcheck(const Case&c,const Box&b,LL target){vector<int>v;array<int,15>ix;ix.fill(-1);for(int e=0;e<15;e++)if(b.l[e]!=b.h[e]){ix[e]=v.size();v.push_back(e);}int n=v.size();for(auto t:triangles)if(ix[t[0]]>=0&&ix[t[1]]>=0&&ix[t[2]]>=0){auto a=slope(c.mask[t[0]]),d=slope(c.mask[t[1]]),e=slope(c.mask[t[2]]);int s=0;for(auto p:perms)s+=a[p[0]]*d[p[1]]*e[p[2]];if(s)return false;}
 Q z=0;vector<Q>g(n);vector<vector<Q>>H(n,vector<Q>(n));array<array<Q,3>,15>A{},B{};
 for(int e=0;e<15;e++){auto cs=colors(c.mask[e]);if(cs.size()==1){A[e][cs[0]]=1;continue;}Q l=Q(b.l[e])/G,w=Q(b.h[e]-b.l[e])/G;A[e][cs[0]]=1-l;A[e][cs[1]]=l;B[e][cs[0]]=-w;B[e][cs[1]]=w;z+=c.w[e]*l*(1-l);if(ix[e]>=0){int i=ix[e];g[i]+=c.w[e]*w*(1-2*l);H[i][i]-=2*c.w[e]*w*w;}}
 for(auto t:triangles)for(auto p:perms){for(int bits=0;bits<7;bits++){Q f=1;vector<int>a;for(int k=0;k<3;k++){int e=t[k];if(bits>>k&1){f*=B[e][p[k]];if(ix[e]>=0)a.push_back(ix[e]);}else f*=A[e][p[k]];}if(f==0)continue;if(a.empty())z+=f;else if(a.size()==1)g[a[0]]+=f;else if(a.size()==2){H[a[0]][a[1]]+=f;H[a[1]][a[0]]+=f;}}}
 Q T=Q(target)/S;if(!n)return z<=T;
 vector<vector<Q>>N=H;for(auto&r:N)for(auto&x:r)x=-x;
 if(psd(N)){vector<Q>p,ng=g;for(auto&x:ng)x=-x;if(solve(H,ng,p)){Q f=z;for(int i=0;i<n;i++)f+=g[i]*p[i]/2;if(f<=T)return true;}}
 // Centered spectral sufficient certificate: f(1/2)+|center gradient|/2
 // plus a uniform upper eigenvalue bound on H/4.
 Q val=z;vector<Q>gg=g;for(int i=0;i<n;i++){val+=g[i]/2;for(int j=0;j<n;j++){val+=H[i][j]/8;gg[i]+=H[i][j]/2;}}for(auto x:gg)val+=absq(x)/2;if(val<=T){Q sh=2*(T-val)/n;vector<vector<Q>>M=H;for(int i=0;i<n;i++)for(int j=0;j<n;j++)M[i][j]=(i==j?sh:Q(0))-H[i][j]/4;if(psd(M))return true;}
 // Inward-corner certificate for small active faces.
 if(n<=8)for(int bits=0;bits<(1<<n);bits++){Q f=z;vector<Q>gg=g;for(int i=0;i<n;i++){if(bits>>i&1)f+=g[i];for(int j=0;j<n;j++)if(bits>>j&1){gg[i]+=H[i][j];if(bits>>i&1)f+=H[i][j]/2;}}if(f>T)continue;bool ok=true;vector<int>sign(n);for(int i=0;i<n;i++){sign[i]=bits>>i&1?-1:1;if(sign[i]*gg[i]>0)ok=false;}if(!ok)continue;vector<vector<Q>>M=H;for(int i=0;i<n;i++)for(int j=0;j<n;j++){Q a=-sign[i]*sign[j]*H[i][j];M[i][j]=i==j?a:min(Q(0),a);}if(psd(M))return true;}
 return false;
}
FS init(const Case&c,Box&b){FS f;for(int e=0;e<15;e++)if(__builtin_popcount((unsigned)c.mask[e])==2){b.h[e]=G;f.push_back({{e},{0,c.w[e]*S/2,0},{0,c.w[e]*S/2,0}});}for(auto t:triangles){Factor a;for(int e:t)if(b.h[e])a.v.push_back(e);sort(a.v.begin(),a.v.end());int sz=pw[a.v.size()];a.lo.resize(sz);for(int i=0;i<sz;i++){array<array<int,3>,3>p{};for(int j=0;j<3;j++){int e=t[j];auto cs=colors(c.mask[e]);if(cs.size()==1)p[j][cs[0]]=2;else{int k=i/pw[pos(a.v,e)]%3;p[j][cs[0]]=2-k;p[j][cs[1]]=k;}}LL z=0;for(auto q:perms)z+=p[0][q[0]]*p[1][q[1]]*p[2][q[2]];a.lo[i]=z*(S/8);}a.hi=a.lo;f.push_back(move(a));}return f;}
long long NODELIMIT=100000;int BOUNDLIM=11;
bool prove(const Case&c,FS f,Box b,LL target,Stats&st,int dep=0){st.nodes++;st.depth=max(st.depth,dep);if(st.nodes>NODELIMIT||dep>100)return false;mono(f,b,st);LL upper=0;for(auto&a:f)upper+=*max_element(a.hi.begin(),a.hi.end());if(upper<=target){st.quick++;return true;}
 if(quadcheck(c,b,target)){st.quad++;return true;}
 if(bound(f,6)<=target){st.mb++;return true;}if(bound(f,BOUNDLIM)<=target){st.exact++;return true;}
 int e=-1;__int128 best=-1;for(int i=0;i<15;i++)if(b.h[i]-b.l[i]>=2){__int128 w=b.h[i]-b.l[i];__int128 score=w*w*c.w[i];if(score>best){best=score;e=i;}}if(e<0)return false;
 LL mid=(b.h[e]+b.l[e])/2;Box a=b,d=b;a.h[e]=mid;d.l[e]=mid;return prove(c,splitv(f,e,0),a,target,st,dep+1)&&prove(c,splitv(f,e,1),d,target,st,dep+1);}
int main(int argc,char**argv){pw[0]=1;for(int i=1;i<17;i++)pw[i]=3*pw[i-1];int k=0;int idx[6][6];for(int a=0;a<6;a++)for(int b=a+1;b<6;b++){edges[k]={a,b};idx[a][b]=idx[b][a]=k++;}for(int a=0;a<6;a++)for(int b=a+1;b<6;b++)for(int c=b+1;c<6;c++)triangles.push_back({idx[a][b],idx[a][c],idx[b][c]});array<int,3>p={0,1,2};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));
 if(argc>1)NODELIMIT=atoll(argv[1]);if(argc>2)BOUNDLIM=atoi(argv[2]);int id,target64;while(cin>>id>>target64){Case c;for(int&i:c.d)cin>>i;for(int&i:c.mask)cin>>i;for(int&i:c.w)cin>>i;LL target=LL(target64)*S/64;Box b;auto f=init(c,b);Stats st;auto start=chrono::steady_clock::now();bool ok=prove(c,move(f),b,target,st);cout<<(ok?"PASS":"FAIL")<<' '<<id<<' '<<st.nodes<<' '<<st.depth<<' '<<st.mono<<' '<<st.quad<<' '<<st.quick<<' '<<st.mb<<' '<<st.exact<<' '<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}}
