#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Mat=array<int,4>; using Vec=vector<int>; using Mask=uint32_t;
int mod(int x,int p){x%=p;return x<0?x+p:x;}
Mat mul(Mat a,Mat b){return {mod(a[0]*b[0]+a[1]*b[2],5),mod(a[0]*b[1]+a[1]*b[3],5),mod(a[2]*b[0]+a[3]*b[2],5),mod(a[2]*b[1]+a[3]*b[3],5)};}
Mat inv(Mat a){return {a[3],mod(-a[1],5),mod(-a[2],5),a[0]};}
const Mat I={1,0,0,1}; vector<Mat> H; int hm[24][24],hi[24];
int index(Mat a){auto it=find(H.begin(),H.end(),a);assert(it!=H.end());return it-H.begin();}
void group(){set<Mat> Q={I};bool more=true;while(more){more=false;auto q=Q;for(Mat x:q)for(Mat g:{Mat{0,1,4,0},Mat{0,2,2,0}})more|=Q.insert(mul(x,g)).second;}assert(Q.size()==8);H.push_back(I);for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++){Mat x={a,b,c,d};if(x==I||mod(a*d-b*c,5)!=1)continue;bool ok=true;for(Mat q:Q)if(!Q.count(mul(mul(x,q),inv(x))))ok=false;if(ok)H.push_back(x);}assert(H.size()==24);for(int i=0;i<24;i++){hi[i]=index(inv(H[i]));for(int j=0;j<24;j++)hm[i][j]=index(mul(H[i],H[j]));}set<pair<int,int>> rows;for(auto h:H)rows.insert({h[0],h[1]});assert(rows.size()==24);}
using K5=array<int,5>;
vector<K5> orbits(){set<K5> seen;vector<K5> out;for(int a=0;a<24;a++)for(int b=a;b<24;b++)for(int c=b;c<24;c++)for(int d=c;d<24;d++)for(int e=d;e<24;e++){K5 k={a,b,c,d,e};if(seen.count(k))continue;assert(k[0]==0);out.push_back(k);for(int l=0;l<24;l++)for(int r=0;r<24;r++){K5 w;for(int j=0;j<5;j++)w[j]=hm[hm[l][k[j]]][r];sort(w.begin(),w.end());seen.insert(w);}}assert(seen.size()==98280);return out;}
int inverse(int x,int p){for(int y=1;y<p;y++)if(mod(x*y,p)==1)return y;assert(false);return 0;}
// Returns pivot columns of full RREF; trailing column may be RHS.
Vec rref(vector<Vec>& a,int n,int p){int r=0;Vec piv;for(int c=0;c<n;c++){int i=r;while(i<(int)a.size()&&!a[i][c])i++;if(i==(int)a.size())continue;swap(a[r],a[i]);int u=inverse(a[r][c],p);for(int& x:a[r])x=mod(x*u,p);for(i=0;i<(int)a.size();i++)if(i!=r&&a[i][c]){int k=a[i][c];for(int j=c;j<(int)a[i].size();j++)a[i][j]=mod(a[i][j]-k*a[r][j],p);}piv.push_back(c);r++;}return piv;}
vector<Vec> counts(const K5& k){vector<Vec> a(24,Vec(25));for(int g=0;g<24;g++){for(int x:k)a[g][hm[g][x]]++;a[g][24]=5;}auto p=rref(a,24,7);Vec free;for(int i=0;i<24;i++)if(find(p.begin(),p.end(),i)==p.end())free.push_back(i);Vec n(24);vector<Vec> out;auto dfs=[&](auto&&self,int s,int sum)->void{if(s<(int)free.size()){for(int z=0;z<=5&&sum+z<=24;z++){n[free[s]]=z;self(self,s+1,sum+z);}return;}for(int i=0;i<(int)p.size();i++){int z=a[i][24];for(int j:free)z-=a[i][j]*n[j];z=mod(z,7);if(z>5)return;n[p[i]]=z;}if(accumulate(n.begin(),n.end(),0)!=24)return;for(int g=0;g<24;g++){int z=0;for(int x:k)z+=n[hm[g][x]];if(z!=5)return;}out.push_back(n);};dfs(dfs,0,0);return out;}
// In quotient, point (h,t) represents A*(t,0,h). Right multiply by (v,k).
int action[600][120];void actions(){for(int d=0;d<600;d++){int k=d/25,v=d%25,x=v/5,y=v%5;for(int h=0;h<24;h++)for(int t=0;t<5;t++)action[d][5*h+t]=5*hm[h][k]+mod(t+H[h][0]*x+H[h][1]*y,5);}}
uint64_t total_counts=0,forced=0,leaves=0,nodes=0;set<array<int,24>> ys; // each 5-bit mask
int maxdim=0; map<int,long long> dimhist;
// RREF row sums, project all differences into free coordinates, then choose independent
// difference evaluations as coordinates; use exact full-vector RREF to express constraints.
void solve(const K5& k,const Vec& n){Vec start(25);for(int h=0;h<24;h++)start[h+1]=start[h]+n[h];assert(start[24]==24);const int N=32;vector<Vec> rows(24,Vec(N));vector<Vec> diffs;
for(int g=0;g<24;g++){vector<Vec> line;for(int j=0;j<5;j++){int h=hm[g][k[j]];for(int i=start[h];i<start[h+1];i++){Vec f(N);f[i]=1;if(j){f[24+2*(j-1)]=H[g][0];f[25+2*(j-1)]=H[g][1];}line.push_back(f);}}assert(line.size()==5);for(auto&f:line)for(int i=0;i<N;i++)rows[g][i]=mod(rows[g][i]+f[i],5);for(int a=0;a<5;a++)for(int b=0;b<a;b++){Vec f(N);for(int i=0;i<N;i++)f[i]=mod(line[a][i]-line[b][i],5);diffs.push_back(f);}}
// Normalize f by 3-dimensional gauge (constant + ell(h u)): rather than fixing coordinates,
// take row-sum + difference RREF; nullspace of all differences changes each row by a constant.
// Such null directions may change Y, so explicitly remove only known gauge, then enumerate all remaining directions.
// Choose three occurrence coordinates with affinely independent covectors if available.
// Every n from row sums has at least five occupied H fibers, so three noncollinear covectors unless
// they lie on an affine line of five points. In that case choose maximal independent gauge constraints.
vector<Vec> gauge; vector<int> gidx;for(int h=0;h<24;h++)if(n[h]){Vec z={1,H[h][0],H[h][1]};auto w=gauge;w.push_back(z);auto pv=rref(w,3,5);if(pv.size()>gauge.size()){gauge.push_back(z);gidx.push_back(start[h]);}if(gauge.size()==3)break;}for(int i:gidx){Vec f(N);f[i]=1;rows.push_back(f);}auto piv=rref(rows,N,5);Vec free;for(int i=0;i<N;i++)if(find(piv.begin(),piv.end(),i)==piv.end())free.push_back(i);int d=free.size();maxdim=max(maxdim,d);dimhist[d]++;
// Each variable is a linear form in free vars.
vector<Vec> orig(N,Vec(d));for(int j=0;j<d;j++)orig[free[j]][j]=1;for(int i=0;i<(int)piv.size();i++)for(int j=0;j<d;j++)orig[piv[i]][j]=mod(-rows[i][free[j]],5);
set<Vec> unique;for(auto f:diffs){for(int i=0;i<(int)piv.size();i++)if(f[piv[i]]){int t=f[piv[i]];for(int j=0;j<N;j++)f[j]=mod(f[j]-t*rows[i][j],5);}Vec q;for(int j:free)q.push_back(f[j]);auto it=find_if(q.begin(),q.end(),[](int z){return z!=0;});if(it==q.end()){forced++;return;}int a=inverse(*it,5);for(int& z:q)z=z*a%5;unique.insert(q);}
// Take an independent subset of the nonzero forms. Enumerate their values (all nonzero),
// fixing first to 1 by common scalar. Extend with coordinate forms for any complementary variables.
vector<Vec> basis;vector<Vec> reduced;Vec bp;
for(auto q:unique){Vec f=q;for(int i=0;i<(int)bp.size();i++){int t=f[bp[i]];for(int j=0;j<d;j++)f[j]=mod(f[j]-t*reduced[i][j],5);}auto it=find_if(f.begin(),f.end(),[](int z){return z!=0;});if(it==f.end())continue;int p=it-f.begin(),a=inverse(*it,5);for(int& z:f)z=z*a%5;bp.push_back(p);reduced.push_back(f);basis.push_back(q);}
int rank=basis.size();for(int j=0;j<d;j++)if(find(bp.begin(),bp.end(),j)==bp.end()){Vec f(d);f[j]=1;basis.push_back(f);}assert((int)basis.size()==d);vector<Vec> aug(d,Vec(2*d));for(int i=0;i<d;i++){copy(basis[i].begin(),basis[i].end(),aug[i].begin());aug[i][d+i]=1;}assert(rref(aug,d,5).size()==(size_t)d);
// original free vars = inverse basis matrix times evaluations.
auto coords=[&](const Vec& q){Vec f(d);for(int i=0;i<d;i++)for(int j=0;j<d;j++)f[j]=(f[j]+q[i]*aug[i][d+j])%5;return f;};
vector<vector<Vec>> bucket(d);for(auto q:unique){auto f=coords(q);int last=d-1;while(last>=0&&!f[last])last--;assert(last>=0&&last<rank);bucket[last].push_back(f);}vector<Vec> cf;for(int i=0;i<N;i++)cf.push_back(coords(orig[i]));Vec v(d);auto eval=[&](const Vec& q){int z=0;for(int i=0;i<d;i++)z+=q[i]*v[i];return z%5;};
auto search=[&](auto&& self,int s)->void{nodes++;if(s==d){leaves++;array<int,24> y{};for(int h=0;h<24;h++)for(int i=start[h];i<start[h+1];i++)y[h]|=1<<eval(cf[i]);for(int h=0;h<24;h++)assert(__builtin_popcount((unsigned)y[h])==n[h]);for(int g=0;g<24;g++){int mask=0;for(int j=0;j<5;j++){int h=hm[g][k[j]],off=j?mod(H[g][0]*eval(cf[24+2*(j-1)])+H[g][1]*eval(cf[25+2*(j-1)]),5):0;for(int t=0;t<5;t++)if(y[h]>>t&1){int bit=1<<((t+off)%5);assert(!(mask&bit));mask|=bit;}}assert(mask==31);}ys.insert(y);return;}int lo=s<rank?1:0,hi=s==0?1:4;for(int z=lo;z<=hi;z++){v[s]=z;bool ok=true;for(auto& f:bucket[s]){int u=0;for(int i=0;i<=s;i++)u+=f[i]*v[i];if(u%5==0){ok=false;break;}}if(ok)self(self,s+1);}};search(search,0);
}
int split(const array<int,24>& y,int d){vector<int> pts;array<int,120> index;index.fill(-1);for(int h=0;h<24;h++)for(int t=0;t<5;t++)if(y[h]>>t&1){index[5*h+t]=pts.size();pts.push_back(5*h+t);}assert(pts.size()==24);const Mask FULL=(1u<<24)-1;struct C{int id;Mask mask;array<int,24> im;};vector<C> c;for(int a=1;a<600;a++){C x{a,0,{}};for(int i=0;i<24;i++){int j=index[action[a][pts[i]]];x.im[i]=j;if(j>=0&&j!=i)x.mask|=1u<<i;}if(__builtin_popcount(x.mask)>=24/d)c.push_back(x);}auto exact=[&](const vector<Mask>& pl){vector<vector<Mask>> by(24);for(Mask m:pl)for(int i=0;i<24;i++)if(m>>i&1)by[i].push_back(m);auto dfs=[&](auto&&self,Mask rem)->bool{if(!rem)return true;int best=-1,n=100;for(int i=0;i<24;i++)if(rem>>i&1){int k=0;for(Mask m:by[i])if((m&rem)==m)k++;if(k<n){best=i;n=k;if(!n)return false;}}for(Mask m:by[best])if((m&rem)==m&&self(self,rem^m))return true;return false;};return dfs(dfs,FULL);};
if(d==2){for(auto&a:c){vector<Mask> pl;for(int i=0;i<24;i++)if(a.mask>>i&1)pl.push_back((1u<<i)|(1u<<a.im[i]));if(exact(pl))return 1;}return 0;}
for(int a=0;a<(int)c.size();a++)for(int b=a+1;b<(int)c.size();b++){Mask m=c[a].mask&c[b].mask;for(int i=0;i<24;i++)if((m>>i&1)&&c[a].im[i]==c[b].im[i])m^=1u<<i;if(__builtin_popcount(m)<24/d)continue;if(d==3){vector<Mask> pl;for(int i=0;i<24;i++)if(m>>i&1)pl.push_back((1u<<i)|(1u<<c[a].im[i])|(1u<<c[b].im[i]));if(exact(pl))return 1;continue;}for(int e=b+1;e<(int)c.size();e++){Mask w=m&c[e].mask;if(__builtin_popcount(w)<6)continue;vector<Mask> pl;for(int i=0;i<24;i++)if(w>>i&1){Mask p=(1u<<i)|(1u<<c[a].im[i])|(1u<<c[b].im[i])|(1u<<c[e].im[i]);if(__builtin_popcount(p)==4)pl.push_back(p);}if(pl.size()>=6&&exact(pl))return 1;}}return 0;}
int main(int argc,char**argv){group();actions();auto ks=orbits();cerr<<"orbits "<<ks.size()<<"\n";int from=argc>1?atoi(argv[1]):0,to=argc>2?atoi(argv[2]):ks.size();for(int i=from;i<to;i++){auto ns=counts(ks[i]);total_counts+=ns.size();for(auto& n:ns)solve(ks[i],n);if(i%10==0)cerr<<i<<" counts "<<total_counts<<" nodes "<<nodes<<" leaves "<<leaves<<" Y "<<ys.size()<<" maxdim "<<maxdim<<"\n";}cerr<<"TOTAL counts "<<total_counts<<" forced "<<forced<<" nodes "<<nodes<<" leaves "<<leaves<<" Y "<<ys.size()<<" maxdim "<<maxdim<<"\n";for(auto [d,n]:dimhist)cerr<<d<<":"<<n<<" ";cerr<<"\n";int b2=0,b3=0,b4=0;map<int,int> stab;for(auto& y:ys){b2+=split(y,2);b3+=split(y,3);b4+=split(y,4);int z=0;for(int a=0;a<600;a++){bool ok=true;for(int h=0;h<24;h++)for(int t=0;t<5;t++)if(y[h]>>t&1){int q=action[a][5*h+t];if(!(y[q/5]>>(q%5)&1))ok=false;}z+=ok;}stab[z]++;}for(auto [z,n]:stab)cerr<<"STAB "<<z<<" "<<n<<"\n";cerr<<"SPLITS d=2,3,4 "<<b2<<" "<<b3<<" "<<b4<<"\n";assert(!b2&&!b4);}
