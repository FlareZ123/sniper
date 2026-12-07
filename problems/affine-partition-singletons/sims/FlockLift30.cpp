#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <set>
#include <map>
#include <chrono>
#include <bitset>
#include <numeric>
#include <fstream>
#include <sstream>
using namespace std;
constexpr int p=5,N=125,NA=625,MAX=800;
using A3=array<int,3>; using A4=array<int,4>; using Flock=array<int,p>; using Bits=bitset<MAX>;
int mod(int x){x%=p;if(x<0)x+=p;return x;}
int id3(A3 a){return (a[0]*p+a[1])*p+a[2];}
int id4(A4 a){return ((a[0]*p+a[1])*p+a[2])*p+a[3];}
A3 a3(int i){return {i/(p*p),(i/p)%p,i%p};}
A4 a4(int i){return {i/(p*p*p),(i/(p*p))%p,(i/p)%p,i%p};}
int add3[N][N],sub3[N][N]; bool admiss[N];
int det(A4 a){return mod(a[0]*a[3]-a[1]*a[2]);}
int B(A4 a,A4 b){return mod(a[0]*b[3]+a[3]*b[0]-a[1]*b[2]-a[2]*b[1]);}
vector<Flock> shapes,flocks;vector<int> fshape,fshift;vector<bool> linear;
vector<vector<vector<int>>> diff;
vector<vector<Bits>> rel;
vector<array<int,4>> bases;
void enumF(vector<int>&cur,int start,vector<Flock>&out){if(cur.size()==p){Flock f;copy(cur.begin(),cur.end(),f.begin());out.push_back(f);return;}for(int x=start;x<N;x++){bool ok=1;for(int y:cur)if(!admiss[sub3[x][y]]){ok=0;break;}if(ok){cur.push_back(x);enumF(cur,x+1,out);cur.pop_back();}}}
Flock shift(Flock f,int s){for(int&x:f)x=add3[x][s];sort(f.begin(),f.end());return f;}
void prep(){for(int i=0;i<N;i++){auto a=a3(i);admiss[i]=1;for(int t=0;t<p;t++)if(!mod(a[0]+a[1]*t+a[2]*t*t))admiss[i]=0;for(int j=0;j<N;j++){auto b=a3(j);add3[i][j]=id3({mod(a[0]+b[0]),mod(a[1]+b[1]),mod(a[2]+b[2])});sub3[i][j]=id3({mod(a[0]-b[0]),mod(a[1]-b[1]),mod(a[2]-b[2])});}}
 vector<Flock> all;vector<int>cur{0};enumF(cur,1,all);set<Flock> canon;
 for(auto f:all){Flock best=f;for(int x:f)best=min(best,shift(f,sub3[0][x]));canon.insert(best);}for(auto f:canon){shapes.push_back(f);set<int>D;for(int x:f)for(int y:f)D.insert(sub3[x][y]);linear.push_back(D.size()==p);}
 for(int j=0;j<(int)shapes.size();j++){set<Flock>seen;for(int s=0;s<N;s++){auto f=shift(shapes[j],s);if(seen.insert(f).second){flocks.push_back(f);fshape.push_back(j);fshift.push_back(s);}}}
 int k=shapes.size();diff.resize(k,vector<vector<int>>(k));for(int i=0;i<k;i++)for(int j=0;j<k;j++){set<int>D;for(int x:shapes[i])for(int y:shapes[j])D.insert(sub3[x][y]);diff[i][j]=vector<int>(D.begin(),D.end());}
 cerr<<"normalized cliques "<<all.size()<<", shapes "<<k<<", total flocks "<<flocks.size()<<", linear shapes "<<count(linear.begin(),linear.end(),true)<<"\n";
}
void prepRel(){int k=shapes.size(),m=flocks.size();rel.resize(NA,vector<Bits>(m));map<array<int,4>,int>hist;
 for(int a=1;a<NA;a++){
  A4 A=a4(a);bool valid=det(A)!=0||(A[2]==0&&A[3]==0&&(A[0]||A[1]));if(!valid)continue;
  bool K[N];for(int f=0;f<N;f++){auto w=a3(f);K[f]=1;for(int u=0;u<p;u++){A4 M{u,w[0],mod(-w[2]),mod(u+w[1])};if(mod(det(A)+2*det(M))==0&&B(A,M)==0&&(A[2]||A[3]||M[2]||M[3])){K[f]=0;break;}}}
  vector<vector<array<bool,N>>>good(k,vector<array<bool,N>>(k));for(int i=0;i<k;i++)for(int j=0;j<k;j++)for(int s=0;s<N;s++){bool ok=1;for(int f:diff[i][j])if(!K[add3[f][s]]){ok=0;break;}good[i][j][s]=ok;}
  array<int,4> count{};for(int i=0;i<m;i++)for(int j=0;j<m;j++)if(good[fshape[i]][fshape[j]][sub3[fshift[i]][fshift[j]]]){rel[a][i].set(j);count[2*!linear[fshape[i]]+!linear[fshape[j]]]++;}
  hist[{det(A)!=0,(A[0]+A[3])%p!=0,count[1]>0,count[3]>0}]++;
 }
 cerr<<"pair type availability histogram (invertible, trace!=0, linear-nonlinear, nonlinear-nonlinear)\n";for(auto [k,v]:hist){for(auto x:k)cerr<<x<<",";cerr<<" = "<<v<<"\n";}
}
int dif(A4 a,A4 b){for(int i=0;i<4;i++)a[i]=mod(a[i]-b[i]);return id4(a);}
int inv(int a){for(int i=1;i<p;i++)if(mod(i*a)==1)return i;abort();}
vector<A4> base0{{0,1,3,3},{0,2,4,1},{0,3,2,2},{0,4,0,1},{1,1,4,2},{1,2,2,3},{1,3,3,1},{2,1,2,4},{2,2,3,2},{3,1,2,1}};
int n=10;long long nodes=0,leaves=0;int pairA[20][20];vector<A4> base;bool solved=0;
Bits support(int a,Bits X){Bits U;for(int i=0;i<(int)flocks.size();i++)if(X[i]){U|=rel[a][i];if(U.count()==flocks.size())break;}return U;}
bool propagate(vector<Bits>&D){bool ch=true;while(ch){ch=false;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){auto Y=D[j]&support(pairA[i][j],D[i]);if(Y.none())return false;if(Y!=D[j]){D[j]=Y;ch=true;}auto X=D[i]&support(pairA[j][i],D[j]);if(X.none())return false;if(X!=D[i]){D[i]=X;ch=true;}}}return true;}
int add25(int a,int b){return mod(a%p+b%p)+p*mod(a/p+b/p);}
int mul25(int a,int b){return mod(a%p*(b%p)+2*(a/p)*(b/p))+p*mod(a%p*(b/p)+a/p*(b%p));}
int neg25(int a){return mod(-a%p)+p*mod(-a/p);}
int eval(A4 M,int t,int row){return add25(M[row],mul25(t,M[row+2]));}
bool leaf(vector<Bits>&D){leaves++;vector<int>f(n);for(int j=0;j<n;j++)for(int i=0;i<(int)flocks.size();i++)if(D[j][i])f[j]=i;
 for(int t=p;t<p*p;t++){
  set<pair<int,int>>Z;for(int j=0;j<n;j++)for(int r:flocks[f[j]]){auto w=a3(r);for(int u=0;u<p;u++){A4 M{u,w[0],mod(-w[2]),mod(u+w[1])};int x=add25(eval(base[j],t,0),mul25(p,eval(M,t,0))),y=add25(eval(base[j],t,1),mul25(p,eval(M,t,1)));Z.insert({x,y});}}
  if(Z.size()!=n*p*p)return false;bool ok=0;
  for(int s=0;s<=p*p;s++){set<int>C;for(auto [x,y]:Z)C.insert(s==p*p?x:add25(y,neg25(mul25(s,x))));if(C.size()==n){ok=1;break;}}
  if(!ok)return false;
 }
 cerr<<"FOUND leaf "<<leaves<<"\n";for(int j=0;j<n;j++){for(int x:base[j])cout<<x<<",";cout<<" flock ";for(int x:flocks[f[j]]){auto a=a3(x);cout<<"("<<a[0]<<","<<a[1]<<","<<a[2]<<")";}cout<<"\n";}return true;
}
bool dfs(vector<Bits>D){nodes++;int j=-1;for(int i=0;i<n;i++)if(D[i].count()>1&&(j<0||D[i].count()<D[j].count()))j=i;if(j<0)return leaf(D);
 for(int i=0;i<(int)flocks.size();i++)if(D[j][i]){auto DD=D;DD[j].reset();DD[j].set(i);if(propagate(DD)&&dfs(DD))return true;}return false;
}
int main(int argc,char**argv){prep();prepRel();n=argc>1?atoi(argv[1]):10;int start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):10000;Bits all,through0;for(int i=0;i<(int)flocks.size();i++){all.set(i);if(flocks[i][0]==0)through0.set(i);}
 ifstream file("reps"+to_string(n)+".txt");string line;int idx=-1;long long gauges=0,acpass=0;auto begin=chrono::steady_clock::now();
 while(getline(file,line)){idx++;if(idx<start)continue;if(idx>=end)break;istringstream ss(line);base0.clear();for(int j=0;j<n;j++){int x,y,u,v;ss>>x>>y>>u>>v;base0.push_back({x,y,mod(u-x),mod(v-y)});}
  for(int a=0;a<p;a++)for(int b=0;b<p;b++){if(!a&&!b)continue;if((a?a:b)!=1)continue;for(int c=0;c<p;c++)for(int d=0;d<p;d++){int dt=mod(a*d-b*c);if(!dt)continue;int z=inv(dt);base=base0;for(auto&M:base)for(int k=0;k<4;k+=2){int x=M[k],y=M[k+1];M[k]=mod(z*(d*x-c*y));M[k+1]=mod(z*(-b*x+a*y));}gauges++;
   for(int i=0;i<n;i++)for(int j=0;j<n;j++)pairA[i][j]=dif(base[i],base[j]);vector<Bits>D(n,all);D[0]=through0;
   if(propagate(D)){acpass++;if(dfs(D)){cerr<<"FOUND rep "<<idx<<" gauge "<<a<<","<<b<<","<<c<<","<<d<<" base "<<line<<"\n";return 0;}}
  }}
  cerr<<"rep "<<idx<<" gauges "<<gauges<<" AC pass "<<acpass<<" nodes "<<nodes<<" leaves "<<leaves<<" time "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
 }
 cerr<<"END reps "<<start<<"-"<<min(idx+1,end)<<" gauges "<<gauges<<" AC pass "<<acpass<<" nodes "<<nodes<<" leaves "<<leaves<<"\n";
}
