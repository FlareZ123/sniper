// Exact, standalone C++17 certificate for the F13 residue-two theorem.
// g++ -O3 -std=c++17 ResidueTwo117Agent95.cpp -o check && ./check
// All arithmetic is integral. Do not compile with -DNDEBUG.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int p=13;
int m(int x){x%=p;return x<0?x+p:x;}
int pw(int x,int a){int r=1;while(a--)r=m(r*x);return r;}
int inv(int x){assert(m(x));return pw(m(x),11);}
using P=array<int,13>;using V=vector<int>;using Mom=array<int,5>;
int power[13][13];
int variance(const P& a,int k){int v=0;for(int z:a)v+=(z-k)*(z-k);return v;}
const P A={0,0,0,0,0,0,1,2,2,2,2,2,2}, B={0,0,0,0,0,0,1,1,1,1,1,1,7}, C={-1,-1,0,0,1,1,1,1,1,1,3,3,3}, D={-1,-1,0,0,0,0,0,0,1,1,1,6,6}, ONE={1,1,1,1,1,1,1,1,1,1,1,1,1};
struct Rec {array<int,7> c;P f;int var,neg,n2;};
vector<Rec> centered[13];
set<P> conicProfiles;
namespace profiles {
int f[13],coef[7];long long tested=0,centeredCount=0;set<P> sortedShapes;
void rec(int j,int d,bool center){if(j<0){tested++;P a;int n=0,neg=0,n2=0;for(int x=0;x<p;x++){int z=f[x];if(z==10)return;if(z>10)z-=13;neg+=max(-z,0);if(neg>2)return;n+=z;n2+=z==-2;a[x]=z;}if(n<=0||n%13)return;int k=n/13;if(k>7)return;
 if(!center){assert(!(d==1));assert(!(d<=2&&k<=2));assert(!(d<=5&&k==1));return;}
 if(k!=1)return;Rec r;copy(coef,coef+7,r.c.begin());r.f=a;r.var=variance(a,1);r.neg=neg;r.n2=n2;centered[coef[6]].push_back(r);centeredCount++;P s=a;sort(s.begin(),s.end());sortedShapes.insert(s);if(neg<=1)assert(r.var%6==0);if(r.var==12)assert(s==A);if(r.var==42&&neg==0)assert(s==B);if(r.var==22)assert(s==C);if(r.var==64)assert(s==D);if(r.var==38||r.var==64)assert(neg==2);
 for(int shift=0;shift<p;shift++){P h;bool ok=true;for(int y=0;y<p;y++){h[y]=a[m(y+shift)]+(y==0?2:0);if(h[y]<0||h[y]>9){ok=false;break;}}if(ok){P best=h;for(int c=1;c<p;c++){P q;for(int y=0;y<p;y++)q[y]=h[m(c*y)];best=min(best,q);}conicProfiles.insert(best);}}
 return;}
 for(int c=(j==d?1:0);c<(center&&j==5?1:13);c++){coef[j]=c;for(int x=0;x<p;x++)f[x]=m(f[x]+c*power[x][j]);rec(j-1,d,center);for(int x=0;x<p;x++)f[x]=m(f[x]-c*power[x][j]);}}
void run(){for(int d=1;d<=5;d++)rec(d,d,false);assert(tested==4826796);rec(6,6,true);assert(tested==9282312);assert(centeredCount==86);assert(sortedShapes.size()==12);assert(conicProfiles.size()==11);cout<<"profile range: "<<tested<<" polynomials, "<<centeredCount<<" centered mass-13 records, "<<conicProfiles.size()<<" conic profiles\n";}
}
namespace coupled {
constexpr int b=7;using W=array<int,b>;using Lists=array<vector<Rec>,b>;using Pat=array<int,3*b>;
W t,w;map<Pat,int> pats;long long stages[7];int lambda;set<W> variances;long long terminal=0;int rep;set<array<int,5>> finalCounts;
int interp(const V& vals,int z){int r=0;for(int j=0;j<(int)vals.size();j++){int a=1;for(int h=0;h<(int)vals.size();h++)if(h!=j)a=m(a*m(z-t[h])*inv(t[j]-t[h]));r=m(r+vals[j]*a);}return r;}
void traverse(int d,const Lists& L);
void pick(int d,const Lists& L,V& vals,int n){int j=vals.size();if(j==n){Lists N;for(int i=0;i<b;i++){int v=m(w[i]*interp(vals,t[i]));for(auto& x:L[i])if(x.c[d]==v)N[i].push_back(x);if(N[i].empty())return;}stages[d]++;traverse(d-1,N);return;}set<int> opt;for(auto& r:L[j])opt.insert(m(r.c[d]*inv(w[j])));for(int v:opt){vals.push_back(v);pick(d,L,vals,n);vals.pop_back();}}
void emit(const Lists& L,int i,Pat& pat){if(i==b){pats[pat]++;return;}for(auto& r:L[i]){pat[i]=r.var;pat[b+i]=r.neg;pat[2*b+i]=r.n2;emit(L,i+1,pat);}}
void traverse(int d,const Lists& L){if(d==0){Pat pat;emit(L,0,pat);return;}V vals;pick(d,L,vals,b-d);}
void counts(const vector<W>& ps,int i,int rem,V& chosen,W sum){if(i==(int)ps.size()){if(rem)return;int crossings=0,dirty=0;for(int x:sum){if(x!=156&&x!=208&&x!=234)return;crossings+=x==234;dirty+=x!=156;}if(crossings>1||dirty==0)return;assert(rep==11);assert(ps.size()==5);array<int,5> c;copy(chosen.begin(),chosen.end(),c.begin());finalCounts.insert(c);return;}for(int k=0;k<=rem;k++){W s=sum;for(int j=0;j<b;j++)s[j]+=k*ps[i][j];chosen.push_back(k);counts(ps,i+1,rem-k,chosen,s);chosen.pop_back();}}
void run(){set<int> seen;rep=0;for(int mask=0;mask<(1<<p);mask++)if(__builtin_popcount((unsigned)mask)==b&&!seen.count(mask)){for(int a=1;a<p;a++)for(int s=0;s<p;s++){int k=0;for(int j=0;j<p;j++)if(mask>>j&1)k|=1<<m(a*j+s);seen.insert(k);}int j=0;for(int i=0;i<p;i++)if(mask>>i&1)t[j++]=i;for(int i=0;i<b;i++){int prod=1;for(int h=0;h<b;h++)if(i!=h)prod=m(prod*(t[i]-t[h]));w[i]=inv(prod);}++rep;variances.clear();
 for(lambda=1;lambda<=6;lambda++){Lists L;for(int i=0;i<b;i++)L[i]=centered[m(w[i]*lambda)];fill(stages,stages+7,0);pats.clear();traverse(4,L);terminal+=stages[1];for(auto& [a,v]:pats){W x;copy(a.begin(),a.begin()+b,x.begin());variances.insert(x);if(rep==11){assert(t==W({0,1,3,4,5,7,8}));assert(w==W({11,11,11,12,11,11,11}));assert(lambda==1||lambda==6);for(int j=0;j<b;j++)if(j!=3){if(lambda==1){assert(a[j]==22&&a[b+j]==2&&a[2*b+j]==0);assert(a[3]==12||a[3]==64);}else{assert(a[3]==42);assert(a[j]==12||a[j]==38||a[j]==64);assert(a[j]==a[0]);if(a[j]==12)assert(a[b+j]==0);else assert(a[b+j]==2);if(a[j]==64)assert(a[2*b+j]==0);}}}}}
 if(!variances.empty()){vector<W> ps(variances.begin(),variances.end());for(int n=8;n<=14;n++){V c;counts(ps,0,n,c,W{});}}
 }assert(rep==14&&seen.size()==1716);set<array<int,5>> want={{0,5,1,2,0},{0,6,0,2,0},{1,5,1,0,1},{1,6,0,0,1},{2,5,1,0,0}};assert(finalCounts==want);cout<<"coupled: "<<rep<<" orbits, "<<terminal<<" coefficient leaves, "<<finalCounts.size()<<" variance patterns\n";
 // A center profile with coefficients -6 times a common outer D profile
 // differs from it only by an additive constant in the field.
 for(int c=0;c<p;c++){P f;int n=0,neg=0;bool ok=true;for(int i=0;i<p;i++){int z=m(c-6*D[i]);if(z==10){ok=false;break;}if(z>10)z-=13;f[i]=z;n+=z;neg+=max(-z,0);}assert(!ok||n!=13||neg>2);}
 }
}
namespace split {
using Pt=array<int,2>;
void run(){long long ns=0,local=0;set<V> seen;for(int a=2;a<p;a++)for(int b=a+1;b<p;b++){int A0=m(b*inv(a)),B0=m((b-1)*inv(a-1));for(int mask=0;mask<(1<<12);mask++)if(__builtin_popcount((unsigned)mask)==6){V U,W,W2;for(int x=1;x<p;x++)if(mask>>(x-1)&1){U.push_back(x);W.push_back(m(x*A0));W2.push_back(m(x*B0));}sort(W.begin(),W.end());sort(W2.begin(),W2.end());if(W!=W2)continue;for(int x=2;x<p;x++)if(x!=a&&x!=b)for(int y=x+1;y<p;y++)if(y!=a&&y!=b)for(int z=y+1;z<p;z++)if(z!=a&&z!=b){ns++;vector<Pt> pts;for(int u:U)pts.push_back({u,a});for(int u:W)pts.push_back({u,b});for(int h:{x,y,z})pts.push_back({0,h});array<int,4> count{};bool pass=true;for(int d=0;d<=p;d++){P f{};for(auto u:pts)f[d==p?u[1]:m(u[0]+d*u[1])]++;f[0]--;f[d==p?1:d]--;P g=f;sort(g.begin(),g.end());int type=-1;if(g==ONE)type=0;if(g==A)type=1;if(g==C)type=2;if(g==D)type=3;if(type<0||(d==0&&type!=1)||(d==p&&type!=3)){pass=false;break;}count[type]++;for(int j=1;j<=5;j++){int s=0;for(int r=0;r<p;r++)s=m(s+power[r][j]*f[r]);if(s){pass=false;break;}}if(!pass)break;}
 if(!pass||count!=array<int,4>{6,1,6,1})continue;local++;assert(a==6&&b==8&&W==U&&x==5&&y==7&&z==9);seen.insert(U);}}}assert(ns==15120&&local==2);assert(seen==set<V>({{1,3,4,9,10,12},{2,5,6,7,8,11}}));cout<<"split local: "<<ns<<" candidates, "<<local<<" square-coset models\n";}
}
namespace conicGraph {
map<Mom,int> triples;array<int,12>x;int a[8];long long tested=0,passed=0,targets=0;
void rec(int j){if(j==8){tested++;for(int k=2;k<=4;k++)for(int l=1;l<=5-k;l++){int v=0;for(int r=0;r<12;r++)v+=power[x[r]][k]*power[r+1][l];if(m(v))return;}passed++;for(int A0=0;A0<p;A0++){Mom moments{};for(int k=1;k<=5;k++){int s=0;for(int r=0;r<12;r++)s+=power[m(x[r]+A0)][k];moments[k-1]=m(s);}for(int g:{0,2}){Mom target;for(int k=1;k<=5;k++)target[k-1]=m((k%2?0:2*pw(g,k/2))-moments[k-1]);targets++;assert(!triples.count(target));}}return;}
 for(int c=0;c<p;c++){a[j]=c;for(int r=0;r<12;r++)x[r]=m(x[r]+c*power[r+1][j]);rec(j+1);for(int r=0;r<12;r++)x[r]=m(x[r]-c*power[r+1][j]);}}
void run(){for(int u=0;u<p;u++)for(int v=u+1;v<p;v++)for(int w=v+1;w<p;w++){Mom a;for(int k=1;k<=5;k++)a[k-1]=m(power[u][k]+power[v][k]+power[w][k]);triples[a]++;}assert(triples.size()==286);rec(2);assert(tested==4826809&&passed==349);cout<<"constant conic graph: "<<tested<<" normalized polynomials, "<<passed<<" survivors, "<<targets<<" incompatible central targets\n";}
}
namespace conicNonconstant {
struct Opt{Mom a;int mask;};vector<Opt> opts[16][13][13];using Tab=array<int,5>;
struct Lin {int r=0;vector<array<int,5>> invs;Lin(){}Lin(const V& v):r(v.size()){assert(r<=5);int A[5][10]{};for(int i=0;i<r;i++){for(int j=0;j<r;j++)A[i][j]=power[v[j]][i];A[i][r+i]=1;}for(int i=0;i<r;i++){int j=i;while(j<r&&!A[j][i])j++;assert(j<r);for(int k=0;k<2*r;k++)swap(A[i][k],A[j][k]);int u=inv(A[i][i]);for(int k=0;k<2*r;k++)A[i][k]=m(A[i][k]*u);for(j=0;j<r;j++)if(j!=i){u=A[j][i];for(int k=0;k<2*r;k++)A[j][k]=m(A[j][k]-u*A[i][k]);}}for(int i=0;i<r;i++){array<int,5>a{};for(int j=0;j<r;j++)a[j]=A[i][r+j];invs.push_back(a);}}
 V solve(const Tab& b){V x(r);for(int i=0;i<r;i++){int s=0;for(int j=0;j<r;j++)s+=invs[i][j]*b[j];x[i]=m(s);}return x;}};
struct Solver {int g,ns;V y,n,S1,S2,free1,dep1,free2,dep2;Lin l1,l2;long long assignments=0,second=0,leaves=0;vector<Opt> chosen;Tab rhs1{},rhs2{};Solver(const P& h,int G):g(G){for(int i=0;i<p;i++)if(h[i]){y.push_back(i);n.push_back(h[i]);}ns=y.size();S1.resize(ns);S2.resize(ns);chosen.resize(ns);V depYs;for(int i=0;i<ns;i++){if(i<max(0,ns-5))free1.push_back(i);else{dep1.push_back(i);depYs.push_back(y[i]);}}l1=Lin(depYs);rhs2[0]=m(2*g);}
 void check(){leaves++;for(int a=3;a<=5;a++)for(int b=0;b<=5-a;b++){int s=0;for(int i=0;i<ns;i++)s+=chosen[i].a[a-1]*power[y[i]][b];if(m(s)!=((b==0&&a%2==0)?m(2*pw(g,a/2)):0))return;}assert(false&&"conic candidate survived");}
 void pickOpts(int i){if(i==ns){check();return;}for(auto& a:opts[n[i]][S1[i]][S2[i]]){chosen[i]=a;pickOpts(i+1);}}
 void solve2(const Tab& b){auto v=l2.solve(b);for(int j=0;j<(int)dep2.size();j++)S2[dep2[j]]=v[j];for(int k=0;k<4;k++){int s=0;for(int i=0;i<ns;i++)s+=S2[i]*power[y[i]][k];if(m(s)!=rhs2[k])return;}for(int i:dep2)if(opts[n[i]][S1[i]][S2[i]].empty())return;second++;pickOpts(0);}
 void choose2(int i,Tab b){if(i==(int)free2.size()){solve2(b);return;}int a=free2[i];for(int s=0;s<p;s++)if(!opts[n[a]][S1[a]][s].empty()){S2[a]=s;Tab c=b;for(int j=0;j<4;j++)c[j]=m(c[j]-s*power[y[a]][j]);choose2(i+1,c);}}
 void all2(){assignments++;free2.clear();dep2.clear();V multi;Tab b=rhs2;for(int i=0;i<ns;i++){if(n[i]==1){S2[i]=m(S1[i]*S1[i]);for(int j=0;j<4;j++)b[j]=m(b[j]-S2[i]*power[y[i]][j]);}else multi.push_back(i);}sort(multi.begin(),multi.end(),[&](int a,int b){int x=0,z=0;for(int s=0;s<p;s++){x+=!opts[n[a]][S1[a]][s].empty();z+=!opts[n[b]][S1[b]][s].empty();}return x<z;});V yy;for(int j=0;j<(int)multi.size();j++){int i=multi[j];if(j<max(0,(int)multi.size()-4))free2.push_back(i);else{dep2.push_back(i);yy.push_back(y[i]);}}l2=Lin(yy);choose2(0,b);}
 void choose1(int i,Tab b){if(i==(int)free1.size()){auto v=l1.solve(b);for(int j=0;j<(int)dep1.size();j++)S1[dep1[j]]=v[j];for(int k=0;k<5;k++){int s=0;for(int j=0;j<ns;j++)s+=S1[j]*power[y[j]][k];if(m(s))return;}all2();return;}int a=free1[i];for(int s=0;s<p;s++){S1[a]=s;Tab c=b;for(int j=0;j<5;j++)c[j]=m(c[j]-s*power[y[a]][j]);choose1(i+1,c);}}
 };
void run(){for(int mask=0;mask<(1<<p);mask++){int n=__builtin_popcount((unsigned)mask);Mom a{};for(int x=0;x<p;x++)if(mask>>x&1)for(int j=0;j<5;j++)a[j]=m(a[j]+power[x][j+1]);opts[n][a[0]][a[1]].push_back({a,mask});}long long first=0,second=0,leaves=0;for(auto h:conicProfiles)for(int g:{0,2}){Solver s(h,g);s.choose1(0,s.rhs1);first+=s.assignments;second+=s.second;leaves+=s.leaves;}cout<<"nonconstant conic: "<<first<<" first-moment assignments, "<<second<<" second-moment assignments, "<<leaves<<" complete subsets, no survivor\n";}
}
int main(){for(int x=0;x<p;x++)for(int j=0;j<p;j++)power[x][j]=pw(x,j);profiles::run();coupled::run();split::run();conicGraph::run();conicNonconstant::run();cout<<"PASS F13 residue-two exact certificate\n";}
