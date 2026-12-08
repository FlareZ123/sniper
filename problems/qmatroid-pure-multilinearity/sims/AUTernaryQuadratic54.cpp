// Exact balanced ternary quadratic-head census and arbitrary additive lift obstruction.
#include <memory>
#include <chrono>
#include <cstring>
#include <array>
#include <vector>
#include <map>
#include <set>
#include <iostream>
#include <fstream>
#include <cassert>
#include <algorithm>
#include <bitset>
#include <cstdint>
using namespace std;
using Vec=uint16_t; using Mat=array<Vec,3>;
int a9[9][9],m9[9][9],n9[9],i9[9],bar9[9],norm9[9];
Vec ad[729][729],neg[729],sm[9][729],conjv[729]; unsigned char dot[729][729],dig[729][3];
int aa(int a,int b){return a9[a][b];} int mm(int a,int b){return m9[a][b];} int sub(int a,int b){return aa(a,n9[b]);}
Vec lin(Mat A,Vec x){return ad[ad[sm[dig[x][0]][A[0]]][sm[dig[x][1]][A[1]]]][sm[dig[x][2]][A[2]]];}
int det2(int x,int y){return sub(mm(x%9,y/9),mm(x/9,y%9));}
int va(int x,int y){return aa(x%9,y%9)+9*aa(x/9,y/9);}
int vs(int s,int x){return mm(s,x%9)+9*mm(s,x/9);}
int vb(int x){return bar9[x%9]+9*bar9[x/9];}
struct E {unsigned char x,y,type;}; // type=0 impossible, 1 K-line, 2 scattered
E etab[9][9][9][9];
struct H {Vec w,x,y; int ix,iy; unsigned char coord[729];};
vector<H> hs;
vector<Vec> kproj;
void init(){for(int a=0;a<9;a++)for(int b=0;b<9;b++){a9[a][b]=(a%3+b%3)%3+3*((a/3+b/3)%3);m9[a][b]=(a%3*(b%3)+2*(a/3)*(b/3))%3+3*((a%3*(b/3)+a/3*(b%3))%3);}for(int a=0;a<9;a++){bar9[a]=a%3+3*((3-a/3)%3);norm9[a]=mm(a,bar9[a]);for(int b=0;b<9;b++){if(!aa(a,b))n9[a]=b;if(mm(a,b)==1)i9[a]=b;}}
for(int x=0;x<729;x++){int t=x;for(int j=0;j<3;j++){dig[x][j]=t%9;t/=9;}conjv[x]=bar9[dig[x][0]]+9*bar9[dig[x][1]]+81*bar9[dig[x][2]];for(int a=0;a<9;a++)sm[a][x]=mm(a,dig[x][0])+9*mm(a,dig[x][1])+81*mm(a,dig[x][2]);neg[x]=sm[2][x];}
for(int x=0;x<729;x++)for(int y=0;y<729;y++){ad[x][y]=aa(dig[x][0],dig[y][0])+9*aa(dig[x][1],dig[y][1])+81*aa(dig[x][2],dig[y][2]);dot[x][y]=aa(aa(mm(dig[x][0],dig[y][0]),mm(dig[x][1],dig[y][1])),mm(dig[x][2],dig[y][2]));}
for(int x=1;x<729;x++){bool ok=true;for(int a=2;a<9;a++)if(sm[a][x]<x)ok=false;if(ok)kproj.push_back(x);}assert(kproj.size()==91);
for(int m1=0;m1<9;m1++)for(int m2=0;m2<9;m2++)for(int n1=0;n1<9;n1++)for(int n2=0;n2<9;n2++){vector<int> ker;for(int z=1;z<81;z++){int a=z%9,b=z/9;if(z>vs(2,z))continue;if(!aa(aa(mm(m1,a),mm(m2,b)),aa(mm(n1,bar9[a]),mm(n2,bar9[b]))))ker.push_back(z);}if(ker.size()!=4)continue;int x=ker[0],y=ker[1];assert(x&&y);etab[m1][m2][n1][n2]={(unsigned char)x,(unsigned char)y,(unsigned char)(det2(x,y)?2:1)};}
for(Vec w:kproj){H h{};h.w=w;for(Vec x:kproj)if(!dot[w][x]){if(!h.x)h.x=x;else{h.y=x;break;}}assert(h.x&&h.y);for(int a=0;a<9;a++)for(int b=0;b<9;b++)h.coord[ad[sm[a][h.x]][sm[b][h.y]]]=a+9*b;hs.push_back(h);}assert(hs[0].w==1&&hs[1].w==9);}
struct Type {string name;Mat M;};
int evpoly(int x,int a,int b,int c){return aa(aa(mm(mm(x,x),x),mm(a,mm(x,x))),aa(mm(b,x),c));}
vector<Type> types(){vector<Type> out={{"scalar",{0,0,0}},{"J2+1",{0,1,0}},{"J3",{0,1,9}},{"double+simple",{0,0,81}},{"J2+simple",{0,1,81}}};
set<array<int,3>> done;for(int a=0;a<9;a++)for(int b=a+1;b<9;b++)for(int c=b+1;c<9;c++){array<int,3> x={a,b,c};if(done.count(x))continue;out.push_back({"split3",{(Vec)a,(Vec)(9*b),(Vec)(81*c)}});for(int s=1;s<9;s++)for(int t=0;t<9;t++)for(int f=0;f<2;f++){array<int,3> y={aa(mm(s,f?bar9[a]:a),t),aa(mm(s,f?bar9[b]:b),t),aa(mm(s,f?bar9[c]:c),t)};sort(y.begin(),y.end());done.insert(y);}}assert(done.size()==84);
set<pair<int,int>> d2;for(int a=0;a<9;a++)for(int b=1;b<9;b++){bool irr=true;for(int x=0;x<9;x++)if(!aa(aa(mm(x,x),mm(a,x)),b))irr=false;if(!irr||d2.count({a,b}))continue;out.push_back({"linear+quad",{0,81,(Vec)(9*n9[b]+81*n9[a])}});for(int s=1;s<9;s++)for(int f=0;f<2;f++)d2.insert({mm(s,f?bar9[a]:a),mm(mm(s,s),f?bar9[b]:b)});}assert(d2.size()==36);
set<array<int,3>> d3;for(int a=0;a<9;a++)for(int b=0;b<9;b++)for(int c=1;c<9;c++){bool irr=true;for(int x=0;x<9;x++)if(!evpoly(x,a,b,c))irr=false;if(!irr||d3.count({a,b,c}))continue;out.push_back({"cubic",{9,81,(Vec)(n9[c]+9*n9[b]+81*n9[a])}}); // charpoly x^3+a x^2+b x+c
for(int s=1;s<9;s++)for(int t=0;t<9;t++)for(int f=0;f<2;f++){int A=f?bar9[a]:a,B=f?bar9[b]:b,C=f?bar9[c]:c; // new x=s old+t; p_new(x)=s^3 p((x-t)/s)
 int u=mm(s,A),v=aa(mm(mm(s,s),B),mm(u,t));int w=aa(aa(mm(mm(mm(s,s),s),C),n9[mm(mm(mm(s,s),B),t)]),aa(mm(u,mm(t,t)),n9[mm(mm(t,t),t)]));d3.insert({u,v,w});}}
assert(d3.size()==240);return out;}
// Mx,My,Nbar(x),Nbar(y), in ambient coords; x,y span H. Tests the 4-support condition and nonsingularity on E_H.
bool test(const H&h,Vec mx,Vec my,Vec nx,Vec ny){const E e=etab[dot[h.w][mx]][dot[h.w][my]][dot[h.w][nx]][dot[h.w][ny]];if(!e.type)return false;int a=e.x%9,b=e.x/9;Vec lm=ad[sm[a][mx]][sm[b][my]],ln=ad[sm[bar9[a]][nx]][sm[bar9[b]][ny]];if(e.type==1){assert(dot[h.w][lm]==0&&dot[h.w][ln]==0);return norm9[det2(e.x,h.coord[lm])]!=norm9[det2(e.x,h.coord[ln])];}
int c=e.y%9,d=e.y/9;Vec bx=ad[lm][ln],by=ad[ad[sm[c][mx]][sm[d][my]]][ad[sm[bar9[c]][nx]][sm[bar9[d]][ny]]];assert(dot[h.w][bx]==0&&dot[h.w][by]==0);
int X=h.coord[bx],Y=h.coord[by],bb=det2(e.x,X),cc=det2(Y,e.y); // bb=b*det, cc=c*det
if(!bb||!cc)return false;int delta=sub(det2(e.x,Y),det2(X,e.y)); // (d-a)*det
return (cc==bb&&(delta==bb||delta==n9[bb]))||(cc==n9[bb]&&!delta);}
struct Tester{Mat M;vector<Vec> mx,my;Tester(Mat m):M(m){for(auto h:hs){mx.push_back(lin(M,h.x));my.push_back(lin(M,h.y));}}
bool htest(int j,Mat N)const{auto &h=hs[j];return test(h,mx[j],my[j],lin(N,conjv[h.x]),lin(N,conjv[h.y]));}
};

vector<Mat> census(int id){assert(id>=1&&id<=12);auto ts=types();auto tt=ts.at(id);Tester t(tt.M);int p01=-1,p02=-1,p12=-1;for(int j=0;j<91;j++){if(hs[j].w==81)p01=j;if(hs[j].w==9)p02=j;if(hs[j].w==1)p12=j;}assert(p01>=0&&p02>=0&&p12>=0);assert(hs[p01].x==1&&hs[p01].y==9&&hs[p02].x==1&&hs[p02].y==81&&hs[p12].x==9&&hs[p12].y==81);
vector<vector<int>> p[3];for(int j=0;j<3;j++)p[j].resize(729);vector<bitset<729>> mask12(729);int js[]={p01,p02,p12};for(int k=0;k<3;k++){long long n=0;for(int a=0;a<729;a++)for(int b=0;b<729;b++)if(test(hs[js[k]],t.mx[js[k]],t.my[js[k]],a,b)){p[k][a].push_back(b);if(k==2)mask12[a].set(b);n++;}cerr<<"pair "<<k<<" "<<n<<"\n";}
vector<int> order;for(int j=0;j<91;j++)if(j!=p01&&j!=p02&&j!=p12)order.push_back(j); // all remaining H, lexicographic
vector<long long> passed(89);long long leaf=0;vector<Mat> out;for(int a=0;a<729;a++)for(int b:p[0][a])for(int c:p[1][a])if(mask12[b].test(c)){Mat N{(Vec)a,(Vec)b,(Vec)c};passed[0]++;int k=0;for(int j:order){if(!t.htest(j,N))break;passed[++k]++;}if(k==(int)order.size()){out.push_back(N);leaf++;}}cerr<<"TYPE "<<id<<" "<<tt.name<<" leaves="<<leaf<<" counts";for(int i=0;i<89;i++)if(i<10||i==88)cerr<<' '<<passed[i];cerr<<'\n';return out;}
struct Field729 {Mat powt;Vec C;Vec muls[729][729];Field729(Vec c):C(c){powt={9,81,C};for(int a=0;a<729;a++)for(int b=0;b<729;b++){Vec r=0,t=a;for(int j=0;j<3;j++){r=ad[r][sm[dig[b][j]][t]];t=lin(powt,t);}muls[a][b]=r;}}
Vec mul(Vec a,Vec b){return muls[a][b];}Vec pow(Vec a,int n){Vec r=1;for(;n;n/=2,a=mul(a,a))if(n%2)r=mul(r,a);return r;}
Mat tau(Vec a){return {a,mul(a,pow(9,27)),mul(a,pow(81,27))};}
};
using M6=array<Vec,6>;
const int E6[]={1,3,9,27,81,243};
int digit(Vec x,int j){return j%2?dig[x][j/2]/3:dig[x][j/2]%3;}
Vec rlin(M6 A,Vec x){Vec r=0;for(int j=0;j<6;j++)r=ad[r][sm[digit(x,j)][A[j]]];return r;}
struct Row{uint64_t a=0,b=0;};Row addrow(Row x,Row y){return {(x.a&~(y.a|y.b))|(y.a&~(x.a|x.b))|(x.b&y.b),(x.b&~(y.a|y.b))|(y.b&~(x.a|x.b))|(x.a&y.a)};}Row negrow(Row x){return{x.b,x.a};}
struct Elim{array<Row,36> r{};int rank=0;void add(Row x){while(x.a|x.b){int j=__builtin_ctzll(x.a|x.b);if(!(r[j].a|r[j].b)){r[j]=(x.a>>j&1)?x:negrow(x);rank++;return;}x=addrow(x,(x.a>>j&1)?negrow(r[j]):r[j]);}}
vector<M6> basis(){vector<M6> vs;for(int j=0;j<36;j++)if(!(r[j].a|r[j].b)){Row x{1ull<<j,0};for(int i=35;i>=0;i--)if(r[i].a|r[i].b){int d=(__builtin_popcountll(r[i].a&x.a)+__builtin_popcountll(r[i].b&x.b)+2*(__builtin_popcountll(r[i].a&x.b)+__builtin_popcountll(r[i].b&x.a)))%3;if(d==1)x.b|=1ull<<i;if(d==2)x.a|=1ull<<i;}M6 m{};for(int k=0;k<36;k++)m[k/6]+=E6[k%6]*((x.a>>k&1)+2*(x.b>>k&1));vs.push_back(m);}return vs;}};
int tr9(int a){return aa(a,bar9[a]);}
Row eq(Vec z,Vec w){Row r;for(int j=0;j<6;j++)for(int k=0;k<6;k++){int i=6*j+k,v=digit(w,j)*tr9(dot[z][E6[k]])%3;if(v==1)r.a|=1ull<<i;if(v==2)r.b|=1ull<<i;}return r;}
vector<M6> partners(Mat M,Mat N){Tester t(M);Elim el;el.add({1,0});el.add({2,0});for(int j=0;j<91;j++){auto &h=hs[j];Vec mx=t.mx[j],my=t.my[j],nx=lin(N,conjv[h.x]),ny=lin(N,conjv[h.y]);assert(test(h,mx,my,nx,ny));E e=etab[dot[h.w][mx]][dot[h.w][my]][dot[h.w][nx]][dot[h.w][ny]];Vec x=ad[sm[e.x%9][h.x]][sm[e.x/9][h.y]],y=ad[sm[e.y%9][h.x]][sm[e.y/9][h.y]];if(e.type==2){Vec bx=ad[lin(M,x)][lin(N,conjv[x])],by=ad[lin(M,y)][lin(N,conjv[y])];int b=mm(det2(e.x,h.coord[bx]),i9[det2(e.x,e.y)]),c=mm(det2(h.coord[by],e.y),i9[det2(e.x,e.y)]);assert(b&&c);x=sm[c][x];y=sm[b][y];}for(Vec z:{x,y})for(Vec w:{h.w,sm[3][h.w]})el.add(eq(z,w));}
auto bas=el.basis();cout<<"Q quotient dim "<<bas.size();assert(bas.size()<=12);vector<M6> a{{}};for(auto m:bas){int n=a.size();for(int k=1;k<3;k++)for(int i=0;i<n;i++){M6 q=a[i];for(int j=0;j<6;j++)q[j]=ad[q[j]][sm[k][m[j]]];a.push_back(q);}}
vector<M6> res;for(auto q:a){M6 qn;for(int j=0;j<6;j++)qn[j]=neg[q[j]];if(!(q<qn))continue;bool ok=true;for(Vec x:kproj){for(int s:{1,3,4,5}){Vec y=sm[s][x],qv=rlin(q,y);for(int k=0;k<9;k++)if(qv==sm[k][y]){ok=false;break;}if(!ok)break;}if(!ok)break;}if(ok)res.push_back(q);}cout<<" partners "<<res.size()<<endl;return res;}
Vec traceK(Field729 &f,Vec a){Vec r=ad[ad[a][f.pow(a,9)]][f.pow(a,81)];assert(r<9);return r;}
Mat gram(Field729 &f){Mat G{};for(int j=0;j<3;j++)for(int i=0;i<3;i++)G[j]+=E6[2*i]*traceK(f,f.mul(E6[2*i],E6[2*j]));return G;}
Mat invmat(Mat G){Mat R{};for(Vec x=0;x<729;x++){Vec z=lin(G,x);for(int j=0;j<3;j++)if(z==E6[2*j])R[j]=x;}for(int j=0;j<3;j++)assert(lin(G,R[j])==E6[2*j]);return R;}
struct Case{int C,t,a,r,s;};
const Case cases[]={{24,9,81,27,486},{24,9,95,26,175},{24,9,110,43,608},{163,9,84,21,87},{163,9,95,17,184},{163,9,120,50,349},{11,0,9,0,54},{11,0,81,0,486},{11,0,82,3,492},{11,0,83,6,489}};
M6 I6(){return {1,3,9,27,81,243};}
M6 scal6(Field729&f,int t,int a){M6 v;for(int j=0;j<6;j++)v[j]=ad[f.mul(t,E6[j])][f.mul(a,f.pow(E6[j],27))];return v;}
M6 ma(M6 a,M6 b){for(int j=0;j<6;j++)a[j]=ad[a[j]][b[j]];return a;}
M6 ms(int s,M6 a){for(int j=0;j<6;j++)a[j]=sm[s][a[j]];return a;}
M6 inv6(M6 m){M6 v{};for(int x=0;x<729;x++){Vec y=rlin(m,x);for(int j=0;j<6;j++)if(y==E6[j])v[j]=x;}for(int j=0;j<6;j++)assert(rlin(m,v[j])==E6[j]);return v;}
vector<array<int,3>> pg2(){vector<array<int,3>> v;for(int x=1;x<27;x++){int a=x%3,b=x/3%3,c=x/9;if((a?a:b?b:c)!=1)continue;v.push_back({a,b,c});}assert(v.size()==13);return v;}
struct Quot{array<Row,12> rows{};vector<int> free;int rank=0;void ins(Row x){while(x.a|x.b){int j=__builtin_ctzll(x.a|x.b);if(!(rows[j].a|rows[j].b)){rows[j]=(x.a>>j&1)?x:negrow(x);rank++;return;}x=addrow(x,(x.a>>j&1)?negrow(rows[j]):rows[j]);}}Row red(Row x)const{for(int j=0;j<12;j++)if((rows[j].a|rows[j].b)&&((x.a|x.b)>>j&1))x=addrow(x,(x.a>>j&1)?negrow(rows[j]):rows[j]);return x;}void finish(){for(int j=0;j<12;j++)if(!(rows[j].a|rows[j].b))free.push_back(j);assert(rank==6&&free.size()==6);}
int enc(Row x)const{Row r=red(x);int v=0;for(int j=0;j<6;j++){int k=free[j];v+=E6[j]*((r.a>>k&1)+2*(r.b>>k&1));}return v;}
};
Row pairrow(Vec a,Vec b){Row r;for(int j=0;j<6;j++){int x=digit(a,j),y=digit(b,j);if(x==1)r.a|=1ull<<j;if(x==2)r.b|=1ull<<j;if(y==1)r.a|=1ull<<(j+6);if(y==2)r.b|=1ull<<(j+6);}return r;}
struct MaskData{Quot quot;array<Vec,729> q1,q2;bitset<729> good;int count;};
MaskData mask(Vec x,Vec y,const M6&P,const M6&Q){MaskData d;for(Vec v:{x,y}){d.quot.ins(pairrow(v,0));d.quot.ins(pairrow(0,v));d.quot.ins(pairrow(neg[rlin(P,v)],neg[rlin(Q,v)]));}d.quot.finish();for(int z=0;z<729;z++){d.q1[z]=d.quot.enc(pairrow(z,0));d.q2[z]=d.quot.enc(pairrow(0,z));}d.good.set();for(auto r:pg2())for(int z=0;z<729;z++){Vec a=ad[sm[r[1]][z]][sm[r[0]][neg[rlin(P,z)]]],b=ad[sm[r[2]][z]][sm[r[0]][neg[rlin(Q,z)]]];d.good.reset(ad[d.q1[a]][d.q2[b]]);}d.count=d.good.count();return d;}
vector<Vec> hproj(Field729&f){vector<Vec> h;for(Vec x=1;x<729;x++){bool ok=true;for(Vec a=2;a<729;a++)if(f.pow(a,27)==a&&f.mul(a,x)<x){ok=false;break;}if(ok)h.push_back(x);}assert(h.size()==28);return h;}
pair<Vec,Vec> rep(const Quot&q,int x){Vec a=0,b=0;for(int j=0;j<6;j++){int k=q.free[j];if(k<6)a+=digit(x,j)*E6[k];else b+=digit(x,j)*E6[k-6];}assert(q.enc(pairrow(a,b))==x);return{a,b};}
using U8=unsigned char;
struct Constraint{MaskData m;vector<U8> tr;Constraint(MaskData d):m(move(d)),tr(729*729){for(int s=0;s<729;s++)for(int x=0;x<729;x++)tr[s*729+x]=m.good[ad[s][x]];}Vec image(Vec c,Vec e)const{return ad[m.q1[c]][m.q2[e]];}};
struct Cand{Vec c,e;};
struct Pool{vector<Cand> v;vector<Vec> vals;int ntest;};
struct Oracle{Field729&f;M6 A,B,P,Q,L,R,Ri;array<Vec,6> basis;vector<vector<Constraint>> cs;vector<vector<Cand>> initial;array<unique_ptr<Pool>,6> pools;array<Cand,6> cur;array<long long,7> hits{},trials{};vector<array<Cand,6>> out;int limit=6;bool sign=true;chrono::steady_clock::time_point start;
 Oracle(Field729&ff,M6 a,M6 b,M6 p,M6 q,array<int,3>r,int lim=6,bool sg=true):f(ff),A(a),B(b),P(p),Q(q),limit(lim),sign(sg){L=ma(ms(r[0],I6()),ms(r[2],A));R=ma(ms(r[1],I6()),ms(r[2],B));if(R!=M6{})Ri=inv6(R);Vec h=0;for(Vec x=3;x<729;x++)if(f.pow(x,27)==x){h=x;break;}assert(h>2);basis={1,3,h,f.mul(3,h),f.mul(h,h),f.mul(3,f.mul(h,h))};set<Vec> all{0};for(Vec x:basis){set<Vec> next;for(Vec y:all)for(int k=0;k<3;k++)next.insert(ad[y][sm[k][x]]);all.swap(next);}assert(all.size()==729);
 vector<Vec> span{0};for(int d=0;d<limit;d++){cs.emplace_back();initial.emplace_back();for(Vec z0:span){Vec z=ad[z0][basis[d]],u,v;if(R==M6{}){u=0;v=z;}else{u=z;v=neg[rlin(Ri,rlin(L,u))];}Vec w=ad[rlin(A,u)][rlin(B,v)],x=u?u:v,y=0;for(Vec t:{u,v,w})if(t&&t!=x&&t!=neg[x]){y=t;break;}assert(y);cs[d].emplace_back(mask(x,y,P,Q));}if(d>0){auto&c=cs[d][0];for(int e=0;e<729;e++)for(int b=0;b<729;b++)if(c.m.good[c.image(b,e)])initial[d].push_back({(Vec)b,(Vec)e});}int n=span.size();for(int k=1;k<3;k++)for(int j=0;j<n;j++)span.push_back(ad[span[j]][sm[k][basis[d]]]);}
 start=chrono::steady_clock::now();}
 Pool& pool(int d){if(pools[d])return *pools[d];auto p=make_unique<Pool>();auto &a=cs[d];Vec c=cur[0].c,e=cur[0].e;Vec sh1=a[1].image(c,e),sh2=a[2].image(neg[c],neg[e]);auto *g1=&a[1].tr[729*sh1],*g2=&a[2].tr[729*sh2];for(auto x:initial[d])if(g1[a[1].image(x.c,x.e)]&&g2[a[2].image(x.c,x.e)])p->v.push_back(x);p->ntest=a.size()-3;p->vals.reserve((size_t)p->v.size()*p->ntest);for(auto x:p->v)for(size_t k=3;k<a.size();k++)p->vals.push_back(a[k].image(x.c,x.e));pools[d]=move(p);return *pools[d];}
 void dfs(int d){hits[d]++;if(d==limit){if(d==6)out.push_back(cur);return;}auto &p=pool(d);auto &a=cs[d];int n=a.size();vector<Cand> span{{0,0}};for(int j=0;j<d;j++){int n0=span.size();for(int k=1;k<3;k++)for(int l=0;l<n0;l++)span.push_back({ad[span[l].c][sm[k][cur[j].c]],ad[span[l].e][sm[k][cur[j].e]]});}assert(span.size()==a.size());array<const U8*,243> ptr;for(int k=3;k<n;k++)ptr[k-3]=&a[k].tr[729*a[k].image(span[k].c,span[k].e)];trials[d]+=p.v.size();if(p.ntest==0){for(auto x:p.v){cur[d]=x;dfs(d+1);}return;}const Vec* vv=p.vals.data();for(size_t i=0;i<p.v.size();i++,vv+=p.ntest){int k=0;for(;k<p.ntest;k++)if(!ptr[k][vv[k]])break;if(k==p.ntest){cur[d]=p.v[i];dfs(d+1);}}}
 void run(){auto &a=cs[0][0];int roots=0;for(int q=a.m.good._Find_first();q<729;q=a.m.good._Find_next(q)){if(sign&&q>=neg[q])continue;auto [c,e]=rep(a.m.quot,q);cur[0]={c,e};for(auto &p:pools)p.reset();dfs(1);roots++;if(roots%10==0)cerr<<"root "<<roots<<" hits "<<hits[1]<<","<<hits[2]<<","<<hits[3]<<","<<hits[4]<<","<<hits[5]<<","<<hits[6]<<" sec "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}cout<<"hits";for(int i=1;i<=limit;i++)cout<<" "<<hits[i];cout<<" trials";for(int i=1;i<limit;i++)cout<<" "<<trials[i];cout<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
};
using Lift6=array<Cand,6>;
struct JT{Vec u,v;MaskData m;};
vector<JT> jointts(Field729&f,const M6&A,const M6&B,const M6&P,const M6&Q){vector<JT> ts;auto hp=hproj(f);int k=0;for(auto r:pg2()){if(k++<2)continue;M6 L=ma(ms(r[0],I6()),ms(r[2],A)),R=ma(ms(r[1],I6()),ms(r[2],B)),Ri=inv6(R);for(Vec z:hp){Vec u=z,v=neg[rlin(Ri,rlin(L,u))];Vec w=ad[rlin(A,u)][rlin(B,v)],x=u,y=0;for(Vec t:{v,w})if(t&&t!=x&&t!=neg[x]){y=t;break;}assert(y);ts.push_back({u,v,mask(x,y,P,Q)});}}sort(ts.begin(),ts.end(),[](auto&a,auto&b){return a.m.count<b.m.count;});return ts;}
Cand ev6(const Lift6& l,Vec z){Cand x{0,0};for(int j=0;j<6;j++){x.c=ad[x.c][sm[digit(z,j)][l[j].c]];x.e=ad[x.e][sm[digit(z,j)][l[j].e]];}return x;}
long long joint(Field729&f,const M6&A,const M6&B,const M6&P,const M6&Q,const vector<Lift6>&ds,const vector<Lift6>&es){auto ts=jointts(f,A,B,P,Q);vector<Lift6> sh;for(int x=0;x<3;x++)for(int y=0;y<3;y++)for(int z=0;z<3;z++){Lift6 t;int j=0;for(int a:E6){Vec u=rlin(A,a);t[j++]={ad[sm[y][u]][sm[x][neg[rlin(P,u)]]],ad[sm[z][u]][sm[x][neg[rlin(Q,u)]]]};}sh.push_back(t);}long long pass=0,n=0;vector<int> hist(ts.size());for(auto &v:ds)for(auto &u:es)for(int sign:{1,2})for(auto &g:sh){Lift6 t;for(int j=0;j<6;j++)t[j]={ad[sm[sign][u[j].c]][g[j].c],ad[sm[sign][u[j].e]][g[j].e]};n++;size_t j=0;for(;j<ts.size();j++){auto&s=ts[j];auto a=ev6(t,s.u),b=ev6(v,s.v);if(!s.m.good[ad[s.m.q1[ad[a.c][b.c]]][s.m.q2[ad[a.e][b.e]]]])break;hist[j]++;}if(j==ts.size())pass++;}cout<<"joint D/F "<<ds.size()<<" C/E "<<es.size()<<" tested "<<n<<" pass "<<pass<<" hist";for(int i=0;i<(int)hist.size()&&hist[i];i++)if(i<20||i==hist.size()-1)cout<<" "<<hist[i];cout<<endl;return pass;}

void check_census(){auto ts=types();assert(ts.size()==13);for(int id=1;id<=12;id++){auto out=census(id);assert(out.size()==(id<10?0:id<12?85:1));if(id>=10){Field729 f(ts[id].M[2]);map<Vec,int> norms;int zeros=0;for(auto N:out){if(N==Mat{}){zeros++;continue;}Vec a=N[0];assert(a&&N==f.tau(a));norms[f.pow(a,28)]++;}assert(zeros==1);set<Vec> expected;for(auto c:cases)if(c.t&&c.C==ts[id].M[2])expected.insert(f.pow(c.a,28));assert(norms.size()==expected.size());for(auto [n,v]:norms)assert(v==28&&expected.count(n));}}}
void check_pairs(){int id=0;for(auto c:cases){Field729 f(c.C);Mat M=c.t?Mat{9,81,(Vec)c.C}:Mat{};auto ps=partners(M,f.tau(c.a));assert(ps.size()==4);Mat G=gram(f),Gi=invmat(G);bool match=false;for(auto q:ps){M6 v;for(int j=0;j<6;j++)v[j]=lin(Gi,rlin(q,lin(G,E6[j])));Vec r=sm[2][ad[v[0]][sm[6][v[1]]]],s=ad[v[0]][neg[r]];assert(v==scal6(f,r,s));match|=r==c.r&&s==c.s;}assert(match);cout<<"paired case "<<id++<<" PASS\n";}Field729 f(11);set<Vec> used;int n=0;for(Vec a=3;a<729;a++)if(f.pow(a,27)==a&&!used.count(a)){assert(cases[6+n].a==a);n++;for(int s:{1,2})for(int j:{1,3,9})used.insert(sm[s][f.pow(a,j)]);}assert(n==4&&used.size()==24);}
vector<Lift6> lift_case(int id,int r){auto c=cases[id];Field729 f(c.C);M6 A=scal6(f,3,0),B=scal6(f,c.t,f.pow(c.a,27)),P=A,Q=scal6(f,c.r,c.s);Oracle o(f,A,B,P,Q,pg2()[r]);cout<<"case "<<id<<" relation "<<r<<" basis";for(auto x:o.basis)cout<<" "<<x;cout<<endl;o.run();if(id>=6)for(int j=0;j<6;j++)assert(o.basis[j]==E6[j]);return o.out;}
void check_mixed(int id){int r=id==1?2:0;assert(lift_case(id,r).empty());}
void check_joint(int id){auto d=lift_case(id,0),e=lift_case(id,1);assert(d.size()==6&&e.size()==116);auto c=cases[id];Field729 f(c.C);M6 A=scal6(f,3,0),B=scal6(f,c.t,f.pow(c.a,27)),P=A,Q=scal6(f,c.r,c.s);assert(joint(f,A,B,P,Q,d,e)==0);}
int main(int argc,char**argv){init();string mode=argc>1?argv[1]:"all";if(mode=="census"||mode=="all")check_census();if(mode=="pairs"||mode=="all")check_pairs();if(mode=="mixed")check_mixed(stoi(argv[2]));if(mode=="joint")check_joint(stoi(argv[2]));if(mode=="all"){for(int id=0;id<6;id++)check_mixed(id);for(int id=6;id<10;id++)check_joint(id);}cout<<"PASS "<<mode<<endl;}
