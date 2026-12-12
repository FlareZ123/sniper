// Agent 32: root-realizable quotient-factor/total/covariance certificate.
// Exact arithmetic only. Input: frozen A77 singleton and combined-domain files.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <sstream>
#include <vector>
using namespace std;
using V=array<int,4>; using Poly=vector<int>; using M=vector<vector<int>>; using U=uint64_t;
const int p5[]={1,5,25,125,625}, inv[]={0,1,3,2,4};
int mod(int x){x%=5;return x<0?x+5:x;}
V dec(int x){V a{};for(int &v:a){v=x%5;x/=5;}return a;}
int enc(V a){int r=0;for(int j=0;j<4;j++)r+=mod(a[j])*p5[j];return r;}
V operator+(V a,V b){for(int j=0;j<4;j++)a[j]=mod(a[j]+b[j]);return a;}
V operator*(int k,V a){for(int &v:a)v=mod(k*v);return a;}
int add(int a,int b){return enc(dec(a)+dec(b));}
int norm(int a){V v=dec(a);for(int x:v)if(x)return enc(inv[x]*v);return 0;}
int project(int a,int d){V v=dec(a),u=dec(d),w{};int j=0;while(!u[j])j++;assert(u[j]==1);int k=0;for(int i=0;i<4;i++)if(i!=j)w[k++]=mod(v[i]-v[j]*u[i]);w[3]=v[j];return enc(w);}
vector<int> mons[17],mons3[13],slices[5],kernel;int ind[625],ind3[125],deg[625],next3[125][3];V ex[625];
void setup(){for(int m=0;m<625;m++){ex[m]=dec(m);deg[m]=accumulate(ex[m].begin(),ex[m].end(),0);ind[m]=mons[deg[m]].size();mons[deg[m]].push_back(m);if(m<125){ind3[m]=mons3[deg[m]].size();mons3[deg[m]].push_back(m);for(int j=0;j<3;j++)next3[m][j]=ex[m][j]<4?m+p5[j]:-1;}if(deg[m]==13)slices[ex[m][3]].push_back(ind[m]);}for(int m=0;m<4096;m++){int t=0;for(int j=0;j<12;j++)if(m>>j&1)t^=j+4;if(!t)kernel.push_back(m);}assert(kernel.size()==256&&mons[13].size()==20);}
Poly mul3(const Poly&a,int n,V b,int times){Poly r=a;for(int t=0;t<times;t++,n++){assert(n<12);Poly s(mons3[n+1].size());for(int i=0;i<(int)r.size();i++)if(r[i])for(int j=0;j<3;j++)if(b[j]&&next3[mons3[n][i]][j]>=0){int k=ind3[next3[mons3[n][i]][j]];s[k]=(s[k]+r[i]*b[j])%5;}r=move(s);}return r;}
bool nonzero(const Poly&a){return any_of(a.begin(),a.end(),[](int t){return t!=0;});}
// Linear system: RREF using only unit pivots; solve for every permitted residue.
struct Lin{int n,rank=0;M a,e;vector<int> pivot,free;
 Lin(M A,int N):n(N),a(move(A)),e(a.size(),vector<int>(a.size())){int m=a.size();for(int i=0;i<m;i++)e[i][i]=1;for(int j=0;j<n;j++){int k=rank;while(k<m&&!a[k][j])k++;if(k==m){free.push_back(j);continue;}swap(a[k],a[rank]);swap(e[k],e[rank]);int c=inv[a[rank][j]];for(int&v:a[rank])v=v*c%5;for(int&v:e[rank])v=v*c%5;for(int i=0;i<m;i++)if(i!=rank&&a[i][j]){c=5-a[i][j];for(int h=0;h<n;h++)a[i][h]=(a[i][h]+c*a[rank][h])%5;for(int h=0;h<m;h++)e[i][h]=(e[i][h]+c*e[rank][h])%5;}pivot.push_back(j);rank++;}}
 template<class F> void solve(const vector<int>&b,const vector<int>&mask,F fun)const{int m=a.size();assert((int)b.size()==m&&(int)mask.size()==n);vector<int> rhs(m),v(n);for(int i=0;i<m;i++){for(int j=0;j<m;j++)rhs[i]+=e[i][j]*b[j];rhs[i]=mod(rhs[i]);if(i>=rank&&rhs[i])return;}auto dfs=[&](auto&&self,int h)->void{if(h==(int)free.size()){for(int i=0;i<rank;i++){int q=rhs[i];for(int j:free)q-=a[i][j]*v[j];v[pivot[i]]=mod(q);if(!(mask[pivot[i]]>>v[pivot[i]]&1))return;}fun(v);return;}int j=free[h];for(int t=0;t<5;t++)if(mask[j]>>t&1){v[j]=t;self(self,h+1);}};dfs(dfs,0);}
};
struct Target{Poly p;V l;};
vector<Target> targets(const array<int,12>&y){vector<int> ms=mons[3];for(int j=0;j<4;j++)ms.push_back(p5[j]);M A;vector<int>b;for(int mask:kernel){V v{};for(int g=0;g<12;g++)v=v+(3*(1-2*(mask>>g&1)))*ex[y[g]];vector<int> r;for(int m:ms){int z=1;for(int j=0;j<4;j++)for(int k=0;k<ex[m][j];k++)z=z*v[j]%5;r.push_back(z);}A.push_back(r);b.push_back(mask==0?1:mask==4095?4:0);}vector<Target> t;Lin(A,24).solve(b,vector<int>(24,31),[&](const vector<int>&c){Target T{Poly(20),{}};for(int i=0;i<20;i++){int z=c[i],m=ms[i];for(int j=0;j<4;j++)for(int k=2;k<=ex[m][j];k++)z=z*k%5;T.p[ind[624-m]]=z;}if(!nonzero(T.p))return;for(int j=0;j<4;j++)T.l[j]=c[20+j];t.push_back(move(T));});return t;}
V quad(const Poly&P,V a,V b){V v{};for(int i=0;i<20;i++)if(P[i]){int m=mons[13][i];for(int j=0;j<4;j++)if(a[j]&&ex[m][j]<4){int h=m+p5[j];for(int k=0;k<4;k++)if(b[k]&&ex[h][k]<4){int t=h+p5[k];for(int l=0;l<4;l++)if(ex[t][l]==3)v[l]=mod(v[l]+4*P[i]*a[j]*b[k]);}}}return v;}
// A root-realizable prefix mask: for n selected lifts, possible next e_r given e_1,...,e_(r-1).
struct Group{V u;vector<int> lifts;array<array<array<uint8_t,125>,4>,9> mask{};array<bool,9> possible{};int cap=0;
 void prepare(){int limit=(enc(u)==0||lifts.size()==1)?4:8;array<int,5> e{};e[0]=1;auto rec=[&](auto&&self,int j,int n,array<int,5> z)->void{if(j==(int)lifts.size()){possible[n]=true;cap=max(cap,n);int prefix=0;for(int r=1;r<=4;r++){mask[n][r-1][prefix]|=uint8_t(1u<<z[r]);prefix+=p5[r-1]*z[r];}return;}int t=lifts[j];for(int k=0;k<=min(4,limit-n);k++){self(self,j+1,n+k,z);for(int r=4;r>=1;r--)z[r]=mod(z[r]+t*z[r-1]);}};rec(rec,0,0,e);}
};
struct Basis{array<Poly,20> rows{};void insert(Poly a){for(int i=0;i<20;i++)if(a[i]){if(rows[i].empty()){int c=inv[a[i]];for(int&x:a)x=x*c%5;rows[i]=move(a);return;}int c=a[i];for(int j=i;j<20;j++)a[j]=mod(a[j]-c*rows[i][j]);}}bool contains(Poly a)const{for(int i=0;i<20;i++)if(a[i]){if(rows[i].empty())return false;int c=a[i];for(int j=i;j<20;j++)a[j]=mod(a[j]-c*rows[i][j]);}return true;}};
struct Term{vector<int> r;int k,mx;Poly w;};
struct Stats{U profiles=0,terms=0,passed=0,targetpairs=0,stage[4]={};void merge(const Stats&s){profiles+=s.profiles;terms+=s.terms;passed+=s.passed;targetpairs+=s.targetpairs;for(int j=0;j<4;j++)stage[j]+=s.stage[j];}};
struct Search{vector<Group> g;vector<Target> t;V S;vector<int> counts,act,code;vector<Term> terms;Basis span;Stats st;vector<array<array<uint8_t,125>,14>> reach;bool found=false;int id;
 void build(int j,int n,int k,const Poly&p,vector<int>&r){if(!nonzero(p))return;if(j==(int)act.size()){assert(n+k==13&&k>=1&&k<=4);Poly w(20);for(int i=0;i<(int)p.size();i++)w[ind[mons3[n][i]+125*k]]=p[i];span.insert(w);terms.push_back({r,k,*max_element(r.begin(),r.end()),move(w)});return;}int h=act[j],c=counts[h];for(int a=max(0,c-4);a<=min(c,4-k);a++){if(n+c-a>12)continue;r[j]=a;auto q=mul3(p,n,g[h].u,c-a);build(j+1,n+c-a,k+a,q,r);}}
 void exact(const Target&T){int m=act.size();const V x{0,0,0,1};V c0{},c2=quad(T.p,x,x);vector<V> c1(m);for(int j=0;j<m;j++){int h=act[j];c0=c0+counts[h]*quad(T.p,g[h].u,g[h].u);c1[j]=2*quad(T.p,g[h].u,x);}bool z2=enc(c2)==0;vector<Lin> L;for(int k=1;k<=4;k++){M a(slices[k].size(),vector<int>(m));for(const auto&w:terms)if(w.k==k&&w.mx==k){int j=find(w.r.begin(),w.r.end(),k)-w.r.begin();assert(j<m);for(int i=0;i<(int)slices[k].size();i++)a[i][j]=mod(a[i][j]+w.w[slices[k][i]]);}if(k==1){a.push_back(vector<int>(m,1));if(z2)for(int l=0;l<4;l++){vector<int>b(m);for(int j=0;j<m;j++)b[j]=c1[j][l];a.push_back(b);}}if(k==2&&!z2)for(int l=0;l<4;l++)a.push_back(vector<int>(m,mod(-2*c2[l])));L.emplace_back(move(a),m);}
 code.assign(m,0);auto dfs=[&](auto&&self,int k)->void{if(k==5){found=true;return;}vector<int>b;for(int i:slices[k])b.push_back(T.p[i]);for(const auto&w:terms)if(w.k==k&&w.mx<k){int c=1;for(int j=0;j<m;j++)if(w.r[j])c=c*(code[j]/p5[w.r[j]-1]%5)%5;if(c)for(int i=0;i<(int)b.size();i++)b[i]=mod(b[i]-c*w.w[slices[k][i]]);}if(k==1){b.push_back(S[3]);if(z2)for(int l=0;l<4;l++)b.push_back(mod(T.l[l]-c0[l]));}if(k==2&&!z2)for(int l=0;l<4;l++){int v=T.l[l]-c0[l];for(int j=0;j<m;j++){int e=code[j]%5;v-=e*c1[j][l]+e*e*c2[l];}b.push_back(mod(v));}vector<int> masks(m);for(int j=0;j<m;j++){int h=act[j];masks[j]=g[h].mask[counts[h]][k-1][code[j]];if(!masks[j])return;}L[k-1].solve(b,masks,[&](const vector<int>&a){st.stage[k-1]++;for(int j=0;j<m;j++)code[j]+=p5[k-1]*a[j];self(self,k+1);for(int j=0;j<m;j++)code[j]-=p5[k-1]*a[j];});};dfs(dfs,1);
 }
 void test(){st.profiles++;act.clear();for(int j=0;j<(int)g.size();j++)if(counts[j])act.push_back(j);vector<int> r(act.size());terms.clear();span=Basis{};build(0,0,0,Poly{1},r);st.terms+=terms.size();bool pass=false;for(const auto&T:t)if(span.contains(T.p)){pass=true;st.targetpairs++;exact(T);}st.passed+=pass;}
 void rec(int j,int n,int s,int headroom){if(headroom<0||!reach[j][n][s])return;if(j==(int)g.size()){assert(n==0&&s==0);test();return;}for(int k=0;k<=min(n,g[j].cap);k++)if(g[j].possible[k]){counts[j]=k;int w=enc(dec(s)+(-k)*g[j].u);rec(j+1,n-k,w,headroom-max(0,k-4));}}
 void run(){int k=g.size();counts.resize(k);reach.resize(k+1);reach[k][0][0]=1;for(int j=k-1;j>=0;j--)for(int n=0;n<=13;n++)for(int s=0;s<125;s++)if(reach[j+1][n][s])for(int c=0;c<=min(13-n,g[j].cap);c++)if(g[j].possible[c])reach[j][n+c][enc(dec(s)+c*g[j].u)]=1;rec(0,13,enc(S)%125,4);}
};
void print(const Stats&s,ostream&o){o<<s.profiles<<" "<<s.terms<<" "<<s.passed<<" "<<s.targetpairs;for(U x:s.stage)o<<" "<<x;}
int main(int argc,char**argv){setup();assert(argc>=3);ifstream f(argv[1]),d(argv[2]);assert(f&&d);int start=argc>3?atoi(argv[3]):0,end=argc>4?atoi(argv[4]):522,group_limit=argc>5?atoi(argv[5]):10;assert(group_limit>=0&&group_limit<=125);string a,b;Stats total;int id=0,bad=0,used=0;while(getline(f,a)){assert(getline(d,b));int i=id++;if(i<start||i>=end)continue;istringstream x(a),z(b);string h;x>>h;assert(h=="Y");array<int,12> y;for(int&v:y)x>>v;int j,S,n;z>>j>>S>>n;assert(j==i);for(int k=0,w;k<n;k++)z>>w;z>>n;vector<int>D;for(int k=0,v,m;k<n;k++){z>>v>>m;assert(v>0&&v<625&&m>0);D.push_back(v);}assert(z);int dir=1,best=126;for(int l=1;l<625;l++)if(norm(l)==l){set<int> u;for(int v:D)u.insert(project(v,l)%125);if((int)u.size()<best){best=u.size();dir=l;}}if(best>group_limit){cout<<i<<" SKIP "<<best<<endl;continue;}Search c;c.id=i;c.S=dec(project(S,dir));for(int&v:y)v=project(v,dir);c.t=targets(y);map<int,set<int>> G;for(int v:D){int w=project(v,dir);G[w%125].insert(w/125);}for(auto&[u,l]:G){Group g;g.u=dec(u);g.lifts.assign(l.begin(),l.end());g.prepare();c.g.push_back(move(g));}c.run();total.merge(c.st);used++;bad+=c.found;cout<<i<<" "<<D.size()<<" "<<dir<<" "<<best<<" "<<c.t.size()<<" ";print(c.st,cout);cout<<" "<<c.found<<endl;}
 assert(!getline(d,b)&&id==522);cerr<<"CASES "<<used<<" SURVIVORS "<<bad<<" TOTAL ";print(total,cerr);cerr<<"\n";return bad?1:0;}
