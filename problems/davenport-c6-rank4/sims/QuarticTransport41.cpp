#include <array>
#include <vector>
#include <map>
#include <set>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <cassert>
#include <fstream>
#include <sstream>
#include <unordered_map>
using namespace std;
using V=array<int,2>;using T=array<int,12>;using F=array<int,9>;using Q=array<int,4>;using P=array<int,5>;using Tr=array<int,3>;using Mat=array<int,9>;
const int inv[5]={0,1,3,2,4};const int dirs[6]={1,6,11,16,21,5};
vector<int>C;vector<vector<Tr>>cls;int W[16];int md(int a){a%=5;return a<0?a+5:a;}
int addtab[25][25],scale[5][25];int sub(int a,int b){return addtab[a][scale[4][b]];}
void setup(){for(int a=0;a<25;a++){for(int b=0;b<25;b++)addtab[a][b]=md(a%5+b%5)+5*md(a/5+b/5);for(int c=0;c<5;c++)scale[c][a]=md(c*(a%5))+5*md(c*(a/5));}
 map<int,vector<Tr>> M;for(int w=0;w<16;w++)for(int i=0;i<12;i++)W[w]|=(__builtin_popcount(w&(i+4))&1)<<i;
 for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++){int m=(1<<i)|(1<<j)|(1<<k),key=m;for(int w:W)key=min(key,m^w);M[key].push_back({i,j,k});}for(auto&c:M)cls.push_back(c.second);assert(cls.size()==116);for(int m=0;m<4096;m++){int t=0;for(int i=0;i<12;i++)if(m>>i&1)t^=i+4;if(!t)C.push_back(m);}assert(C.size()==256);}
Q triple(int a,int b,int c){int x=a%5,y=a/5,u=b%5,v=b/5,s=c%5,t=c/5;return{md(x*u*s),md(x*u*t+x*v*s+y*u*s),md(x*v*t+y*u*t+y*v*s),md(y*v*t)};}
bool full(const T&v){Q piv[4]{};int rank=0;for(auto &cl:cls){Q a{};for(auto t:cl){Q b=triple(v[t[0]],v[t[1]],v[t[2]]);for(int i=0;i<4;i++)a[i]=md(a[i]+b[i]);}for(int i=0;i<4;i++)if(a[i]){if(piv[i][i]){int k=a[i];for(int j=i;j<4;j++)a[j]=md(a[j]-k*piv[i][j]);}else{int k=inv[a[i]];for(int j=i;j<4;j++)piv[i][j]=md(a[j]*k);if(++rank==4)return true;break;}}}return false;}
Mat eval(int a){int x=a%5,y=a/5,xx=md(x*x),yy=md(y*y);return{int(x!=0),md(xx*x*y),md(xx*yy),md(x*yy*y),int(y!=0),xx,md(x*y),yy,1};}
int val4(F f,int a){auto m=eval(a);int s=0;for(int i=0;i<5;i++)s+=f[i]*m[i];return md(s);}
Q deriv(F f,int a){int x=a%5,y=a/5;return{md(4*f[0]*x+f[1]*y),md(3*f[1]*x+2*f[2]*y),md(2*f[2]*x+3*f[3]*y),md(f[3]*x+4*f[4]*y)};}
// Returns lambda such that a=lambda*b (nonzero lambda); 0 if impossible; 1 if both zero.
int prop(Q a,Q b){int k=0;while(k<4&&!b[k])k++;if(k==4){for(int x:a)if(x)return 0;return 1;}int s=md(a[k]*inv[b[k]]);if(!s)return 0;for(int i=0;i<4;i++)if(a[i]!=md(s*b[i]))return 0;return s;}
Q qscale(Q a,int b){for(int&x:a)x=md(x*b);return a;}
unordered_map<uint32_t,vector<F>> cache;
const vector<F>& polys(uint32_t pts){auto it=cache.find(pts);if(it!=cache.end())return it->second;vector<F> ans;vector<Mat>rows;for(int i=0;i<25;i++)if(pts>>i&1)rows.push_back(eval(i));vector<int>piv;int rank=0,n=rows.size();for(int j=0;j<9;j++){int k=rank;while(k<n&&!rows[k][j])k++;if(k==n)continue;swap(rows[k],rows[rank]);auto&row=rows[rank];int t=inv[row[j]];for(int i=j;i<9;i++)row[i]=md(row[i]*t);for(int k=0;k<n;k++)if(k!=rank&&rows[k][j]){int t=rows[k][j];for(int i=j;i<9;i++)rows[k][i]=md(rows[k][i]-t*row[i]);}piv.push_back(j);rank++;}int cnt=1;for(int i=rank;i<9;i++)cnt*=5;for(int k=1;k<cnt;k++){F a{};int t=k;for(int i=0;i<9;i++)if(find(piv.begin(),piv.end(),i)==piv.end()){a[i]=t%5;t/=5;}for(int i=0;i<rank;i++){int s=0;for(int j=0;j<9;j++)if(j!=piv[i])s-=rows[i][j]*a[j];a[piv[i]]=md(s);}if(!a[0]&&!a[1]&&!a[2])continue;int i=0;while(!a[i])i++;if(a[i]!=1)continue;int roots=0;for(int d:dirs)roots+=val4(a,d)==0;if(roots>=2)ans.push_back(a);}return cache.emplace(pts,move(ans)).first->second;}
array<int,256> sums(const T&t){T s=t;s[0]=scale[4][s[0]];int total=0;for(int a:s)total=addtab[total][a];array<int,256> r{};for(int j=0;j<256;j++){int a=total,m=C[j];while(m){int i=__builtin_ctz(m);a=addtab[a][scale[3][s[i]]];m&=m-1;}r[j]=scale[3][a];}return r;}
uint32_t mask(const array<int,256>& s,int h=0,int delta=0){uint32_t m=0;int d=scale[3][delta];for(int j=0;j<256;j++){int t=addtab[s[j]][(C[j]>>h&1)?scale[4][d]:d];m|=1u<<addtab[t][1];m|=1u<<addtab[t][4];}return m;}
bool pairOK(int t,int u,int v,const F& f,const F&g,const F&h){int a=addtab[u][v],b=addtab[t][v],c=addtab[t][u];if(val4(f,a)||val4(g,b)||val4(h,c))return false;if(!a||!b||!c)return !t&&!u&&!v;
 int l=prop(deriv(f,b),deriv(g,a)),m=prop(deriv(f,c),deriv(h,a));if(!l||!m||qscale(deriv(g,c),l)!=qscale(deriv(h,b),m))return false;
 return true;}
struct Stats{int n=0,good=0,multiple=0;map<int,int> patterns;};
// Compute necessary capacity: possible endpoints for each type, compatible in every matching.
// This diagnostic initially uses only whether any pair is possible, and bound m<=3 for all types
// is NOT assumed (except marked fiber handled separately).
void examine(T t,F f,Stats& st,ostream& os){st.n++;assert(t[0]==1);auto ss=sums(t);auto ps=polys(mask(ss));assert(find(ps.begin(),ps.end(),f)!=ps.end());if(ps.size()>1)st.multiple++;
 int active=0,zeroonly=0;array<vector<pair<int,int>>,12> ok;for(int h=1;h<12;h++){array<vector<F>,25> pf;T s=t;for(int a=0;a<25;a++){s[h]=a;auto& p=polys(mask(ss,h,sub(a,t[h])));if(p.size()&&full(s))pf[a]=p;}for(int u=0;u<25;u++)for(int v=u;v<25;v++){bool yes=false;for(auto&g:pf[u])for(auto&hh:pf[v])if(pairOK(t[h],u,v,f,g,hh))yes=true;if(yes)ok[h].push_back({u,v});}if(ok[h].size())active++;if(ok[h].size()==1&&ok[h][0]==pair<int,int>{0,0})zeroonly++;}
 // Upper bound using original pair sums in W at most 8, and at most 4 copies on a projected line
 // no independent per-fiber multiplicity bounds yet; print candidates for further analysis.
 st.patterns[active]++;if(active)st.good++;os<<"T ";for(int a:t)os<<a<<',';os<<" F ";for(int a:f)os<<a;os<<" active "<<active<<" zeroonly "<<zeroonly<<'\n';for(int h=1;h<12;h++)if(ok[h].size()){os<<h<<':';for(auto [u,v]:ok[h])os<<u<<','<<v<<';';os<<'\n';}
}
vector<T> nozeroY(){vector<T> out;for(int S=2;S<4096;S+=2){int k=__builtin_popcount((unsigned)S);if(k!=3&&k!=6&&k!=7&&k!=8)continue;vector<int>proj;bool seen[4096]={};for(int c:C)if(!seen[c&S])seen[c&S]=true,proj.push_back(c&S);
 vector<int> reps;fill(seen,seen+4096,false);for(int m=0;m<4096;m++)if((m&S)==m&&!seen[m]){reps.push_back(m);for(int c:proj)seen[m^c]=true;}
 for(int B=S;;B=(B-1)&S){int sum=k+__builtin_popcount((unsigned)B);for(int r:reps){bool good=true;for(int c:proj){int neg=c^r;int n=sum-2*(__builtin_popcount((unsigned)neg)+__builtin_popcount((unsigned)(neg&B)));if(n%5==0){good=false;break;}}if(!good)continue;for(int c:proj){int neg=c^r;T y{};for(int i=1;i<12;i++)if(S>>i&1)y[i]=md(((B>>i&1)?2:1)*((neg>>i&1)?-1:1));out.push_back(y);}}if(!B)break;}}
 return out;}
void rank1(){auto ys=nozeroY();cerr<<"nozero y "<<ys.size()<<'\n';set<T> tuples;uint64_t before=0;for(int w:W)if((w&1)&&__builtin_popcount((unsigned)w)==6){vector<int> stabil;for(int c:C)if(!(c&w))stabil.push_back(c);assert(stabil.size()==8);for(T y:ys){bool minimal=true;for(int c:stabil){T z=y;for(int i=1;i<12;i++)if(c>>i&1)z[i]=md(-z[i]);if(z<y){minimal=false;break;}}if(!minimal)continue;T t{};for(int i=0;i<12;i++)t[i]=((w>>i)&1)+5*y[i];before++;if(full(t))tuples.insert(t);}}
 cerr<<"base "<<before<<" full "<<tuples.size()<<'\n';F f={1,0,0,0,4,0,0,0,0};Stats st;for(T t:tuples)examine(t,f,st,cout);cerr<<"tuples "<<tuples.size()<<" quartics "<<st.n<<" multiple "<<st.multiple<<" active hist ";for(auto [a,b]:st.patterns)cerr<<a<<':'<<b<<' ';cerr<<" cache "<<cache.size()<<'\n';}

void rank2(const char* path){ifstream in(path);assert(in);int f,roots,n;string ls,co;set<T> tuples;while(in>>f>>ls>>co>>roots>>n){T t{};stringstream s(ls);string a;int i=0;while(getline(s,a,',')){t[i++]=stoi(a);}assert(i==12);t[0]=4;for(int&v:t)v=scale[4][v];assert(t[0]==1);for(int c:C)if(!(c&1)){T u=t;for(int j=1;j<12;j++)if(c>>j&1)u[j]=scale[4][u[j]];tuples.insert(u);}}
 Stats st;for(T t:tuples){auto ss=sums(t);const auto&fs=polys(mask(ss));assert(fs.size());for(auto f:fs)examine(t,f,st,cout);}cerr<<"tuples "<<tuples.size()<<" quartics "<<st.n<<" multiple "<<st.multiple<<" active hist ";for(auto [a,b]:st.patterns)cerr<<a<<':'<<b<<' ';cerr<<" cache "<<cache.size()<<'\n';}

int main(int argc,char**argv){setup();if(argc==2&&string(argv[1])=="rank1")rank1();else if(argc==3&&string(argv[1])=="rank2")rank2(argv[2]);else return 2;}
