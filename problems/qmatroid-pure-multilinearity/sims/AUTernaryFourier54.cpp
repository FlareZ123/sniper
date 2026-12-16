#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <set>
#include <map>
#include <cstdint>
using namespace std;
using M=array<int,3>;
const int N=19683;
int addv[27][27],negv[27],sc[3][27],dig[27][3],fm[27][27],inv[27];
int add(int a,int b){return addv[a][b];}
int mul(int a,int b){return fm[a][b];}
int ap(M a,int x){int y=0; for(int j=0;j<3;j++) y=add(y,sc[dig[x][j]][a[j]]); return y;}
M mm(M a,M b){return {ap(a,b[0]),ap(a,b[1]),ap(a,b[2])};}
M sm(M a,int c){return {sc[c][a[0]],sc[c][a[1]],sc[c][a[2]]};}
M am(M a,M b){return {add(a[0],b[0]),add(a[1],b[1]),add(a[2],b[2])};}
M tr(M a){M b{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)b[i]+=dig[a[j]][i]*(j==0?1:j==1?3:9);return b;}
int enc(M a){return a[0]+27*a[1]+729*a[2];}
M dec(int x){return {x%27,x/27%27,x/729};}
M I={1,3,9};
bool invert(M a){for(int i=1;i<27;i++)if(ap(a,i)==0)return false;return true;}
M power(M a,int n){M b=I;for(;n;n>>=1,a=mm(a,a))if(n&1)b=mm(a,b);return b;}
M field(int a){return {a,mul(a,3),mul(a,9)};}
void init(){for(int x=0;x<27;x++){for(int j=0,y=x;j<3;j++,y/=3)dig[x][j]=y%3;for(int a=0;a<3;a++)for(int j=0;j<3;j++)sc[a][x]+=(a*dig[x][j]%3)*(j==0?1:j==1?3:9);negv[x]=sc[2][x];}
for(int a=0;a<27;a++)for(int b=0;b<27;b++){for(int j=0;j<3;j++)addv[a][b]+=(dig[a][j]+dig[b][j])%3*(j==0?1:j==1?3:9);int t[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)t[i+j]+=dig[a][i]*dig[b][j];for(int i=4;i>=3;i--){t[i-2]+=t[i];t[i-3]+=2*t[i];}for(int i=0;i<3;i++)fm[a][b]+=(t[i]%3)*(i==0?1:i==1?3:9);}
for(int a=1;a<27;a++){for(int b=1;b<27;b++)if(mul(a,b)==1)inv[a]=b;assert(inv[a]);}}
#include <string>
#include <unordered_map>
using U64=uint64_t;
M minv(M a){M r{};for(int j=0;j<3;j++)for(int x=0;x<27;x++)if(ap(a,x)==I[j])r[j]=x;assert(mm(a,r)==I);return r;}
struct Row{U64 a=0,b=0;};
Row sum(Row x,Row y){U64 x0=~(x.a|x.b),y0=~(y.a|y.b);return {(x.a&y0)|(x0&y.a)|(x.b&y.b),(x.b&y0)|(x0&y.b)|(x.a&y.a)};}
Row neg(Row x){return {x.b,x.a};}
Row shifted(Row x,int n){return {x.a<<n,x.b<<n};}
struct Basis{array<Row,36> rows{};int rank=0;bool insert(Row x){while(x.a|x.b){int j=__builtin_ctzll(x.a|x.b);if((rows[j].a|rows[j].b)==0){rows[j]=(x.a>>j&1)?x:neg(x);rank++;return true;}x=sum(x,(x.a>>j&1)?neg(rows[j]):rows[j]);}return false;}};
struct Diag{M p,q;int type;vector<uint8_t> n,unique;string support;};
vector<int> reps;vector<M> generators;vector<vector<int>> rightperm,leftperm;vector<int> transpose;
vector<array<Row,19683>> phase;
vector<Diag> ds;
int key(M p,M q){return enc(p)*N+enc(q);}
// Fourier support with exact projective direction multiplicity.
Diag getdiag(M P,M Q,int ty){Diag d{P,Q,ty,vector<uint8_t>(N,0),vector<uint8_t>(N,255),string(N,'0')};M pt=tr(P),qt=tr(Q);
for(int l=0;l<27;l++)for(int m=0;m<27;m++){int k=negv[add(ap(pt,l),ap(qt,m))];int i=enc({k,l,m});for(int j=0;j<13;j++){int n=rightperm[j][i];if(!d.n[n])d.unique[n]=j;else d.unique[n]=255;d.n[n]++;d.support[n]='1';}}
return d;}
// rightperm uses phi * m_h^T; this corresponds to graph direction indexed by h (D_1 m_(1/h)).
void makephase(){phase.resize(13);for(int j=0;j<13;j++){int h=reps[j];for(int idx=0;idx<N;idx++){M phi=dec(idx);Row r{};for(int z=0;z<3;z++){int t=mul(I[z],inv[h]);for(int block=0;block<2;block++)for(int col=0;col<3;col++)for(int row=0;row<3;row++){int bit=block*9+col*3+row;int v=(dig[t][block+1]*dig[h][col]*dig[phi[z]][row])%3;if(v){Row rr{};if(v==1)rr.a=1ULL<<bit;else rr.b=1ULL<<bit;r=sum(r,rr);}}}phase[j][idx]=r;}}}
void prepare(){init();set<int> used;for(int n=0;n<N;n++){M a=dec(n);if(a==I||used.count(n)||power(a,13)!=I)continue;assert(invert(a));generators.push_back(a);M b=a;for(int i=1;i<=12;i++,b=mm(b,a))used.insert(enc(b));}assert(generators.size()==144);for(int h=1;h<27;h++)if(h<negv[h])reps.push_back(h);assert(reps.size()==13);rightperm.assign(13,vector<int>(N));leftperm.assign(144,vector<int>(N));for(int j=0;j<13;j++){M r=tr(field(reps[j]));for(int n=0;n<N;n++)rightperm[j][n]=enc(mm(dec(n),r));}for(int j=0;j<144;j++)for(int n=0;n<N;n++)leftperm[j][n]=enc(mm(generators[j],dec(n)));for(int n=0;n<N;n++)transpose.push_back(enc(tr(dec(n))));makephase();}
void build(){M frob={1,mul(mul(3,3),3),mul(mul(9,9),9)};vector<M> frobs={I,frob,mm(frob,frob)};set<int> seen;for(int ty=0;ty<2;ty++){M A=ty?M{19,1,3}:field(3),B=ty?M{5,12,1}:field(9);vector<M> base(27);for(int x=0;x<27;x++){base[x]=am(am(sm(I,dig[x][0]),sm(A,dig[x][1])),sm(B,dig[x][2]));if(x)assert(invert(base[x]));}
int total=0,surv=0;map<int,int> counts;for(int p=3;p<27;p++)for(int q=1;q<27;q++){bool independent=true;for(int a=0;a<3;a++)for(int b=0;b<3;b++)if(q==add(a,sc[b][p]))independent=false;if(!independent)continue;total++;Diag d=getdiag(base[p],base[q],ty);int num=0,gidx=-1;for(int j=0;j<144;j++){bool ok=true;for(int x=0;x<N;x++)if(d.n[x]&&!d.n[leftperm[j][x]]){ok=false;break;}if(ok){num++;gidx=j;}}counts[num]++;if(!num)continue;surv++;if(ty)cout<<"noncommuting normalized basis "<<p<<","<<q<<"\n";assert(num==1);M G=generators[gidx];
M K{};bool found=false;for(int a=1;a<27&&!found;a++)if(power(field(a),13)==I&&a!=1){M D{1,a,mul(a,a)};if(!invert(D))continue;M C{1,ap(G,1),ap(G,ap(G,1))};if(!invert(C))continue;M L=mm(D,minv(C));if(mm(L,G)==mm(field(a),L)){K=L;found=true;}}assert(found);
for(int a=1;a<27;a++)for(M F:frobs){M K2=mm(mm(field(a),F),K);M T=tr(minv(K2));M Ti=tr(K2);M P=mm(mm(T,base[p]),Ti),Q=mm(mm(T,base[q]),Ti);if(seen.insert(key(P,Q)).second)ds.push_back(getdiag(P,Q,ty));}
}cout<<"type "<<ty<<" bases "<<total<<" survive "<<surv<<" aligned total "<<ds.size()<<endl;assert(total==432);}}
Row encodepair(M A,M B){Row r{};for(int k=0;k<2;k++){M X=k?B:A;for(int c=0;c<3;c++)for(int i=0;i<3;i++){int v=dig[X[c]][i],b=k*9+c*3+i;if(v==1)r.a|=1ULL<<b;else if(v==2)r.b|=1ULL<<b;}}return r;}
// Gauge E_t = X m_t - B_t X (translation by X of the graph planes).
Basis gauge(const Diag &d,const Diag &e){Basis g;for(int j=0;j<9;j++){M X{};X[j/3]=I[j%3];M Y=sm(tr(X),2);Row r=encodepair(am(mm(X,field(3)),sm(mm(d.p,X),2)),am(mm(X,field(9)),sm(mm(d.q,X),2)));Row u=encodepair(am(mm(Y,field(3)),sm(mm(e.p,Y),2)),am(mm(Y,field(9)),sm(mm(e.q,Y),2)));g.insert(sum(r,shifted(u,18)));}return g;}
int dot(Row x,Row y){return (__builtin_popcountll(x.a&y.a)+__builtin_popcountll(x.b&y.b)+2*(__builtin_popcountll(x.a&y.b)+__builtin_popcountll(x.b&y.a)))%3;}
vector<Row> quotient(const Basis &b,Basis g){int initialRank=g.rank;vector<Row> qs;for(int j=0;j<36;j++)if(!(b.rows[j].a|b.rows[j].b)){Row r{1ULL<<j,0};for(int i=35;i>=0;i--)if(b.rows[i].a|b.rows[i].b){int d=dot(b.rows[i],r);if(d==1)r.b|=1ULL<<i;else if(d==2)r.a|=1ULL<<i;}for(Row eq:b.rows)assert(dot(eq,r)==0);if(g.insert(r))qs.push_back(r);}assert((int)qs.size()==36-b.rank-initialRank);return qs;}
M decodepart(Row r,int block){M out{};for(int c=0;c<3;c++)for(int i=0;i<3;i++){int b=9*block+3*c+i;out[c]+=((r.a>>b&1)+2*(r.b>>b&1))*I[i];}return out;}
M lin(const Diag& d,int t){return am(am(sm(I,dig[t][0]),sm(d.p,dig[t][1])),sm(d.q,dig[t][2]));}
vector<int> graphmult(const Diag& d,M E,M F,bool opposite){vector<int> counts(N);for(int h:reps)for(int x=0;x<27;x++){M T{};for(int z=0;z<3;z++){int t=mul(I[z],inv[h]);T[z]=add(ap(lin(d,t),x),ap(am(sm(E,dig[t][1]),sm(F,dig[t][2])),h));}if(opposite)T=sm(tr(T),2);counts[enc(T)]++;}return counts;}
int literalresidual(const Diag& d,const Diag& e,const Basis& b,const Basis& g){auto qs=quotient(b,g);assert(qs.size()==3);int pass=0;for(int k=0;k<27;k++){Row r{};for(int j=0;j<3;j++)for(int l=0;l<dig[k][j];l++)r=sum(r,qs[j]);M E=decodepart(r,0),F=decodepart(r,1),G=decodepart(r,2),H=decodepart(r,3);if(graphmult(d,E,F,false)==graphmult(e,G,H,true))pass++;}return pass;}
int main(){prepare();build();assert(ds.size()==471);map<string,vector<int>> groups;for(int i=0;i<(int)ds.size();i++)groups[ds[i].support].push_back(i);cout<<"aligned distinct "<<ds.size()<<" support groups "<<groups.size()<<endl;
// One representative W per orbit under simultaneous field-coordinate normalizers and parameter right normalization.
M frob={1,mul(mul(3,3),3),mul(mul(9,9),9)};vector<M> frobs={I,frob,mm(frob,frob)};map<int,int> lookup;for(int i=0;i<(int)ds.size();i++)lookup[key(ds[i].p,ds[i].q)]=i;vector<int> chosen;set<int> visited;
for(int i=0;i<(int)ds.size();i++)if(!visited.count(i)){chosen.push_back(i);vector<int> queue{i};visited.insert(i);for(size_t k=0;k<queue.size();k++){auto &d=ds[queue[k]];auto B=[&](int t){return am(am(sm(I,dig[t][0]),sm(d.p,dig[t][1])),sm(d.q,dig[t][2]));};auto put=[&](M P,M Q){auto it=lookup.find(key(P,Q));if(it==lookup.end()){cerr<<"missing normalization\n";abort();}if(visited.insert(it->second).second)queue.push_back(it->second);};
for(int a=1;a<27;a++){M ai=minv(B(a));put(mm(B(mul(3,a)),ai),mm(B(mul(9,a)),ai));}for(M F:frobs){put(B(ap(F,3)),B(ap(F,9)));for(int a=1;a<27;a++){M T=tr(minv(mm(field(a),F)));M Ti=minv(T);put(mm(mm(T,d.p),Ti),mm(mm(T,d.q),Ti));}}}}
cout<<"chosen W orbits "<<chosen.size()<<endl;assert(chosen.size()==9);
long pairs=0;map<array<int,4>,int> hist;for(int i:chosen){auto &d=ds[i];string s(N,'0');for(int x=0;x<N;x++)s[transpose[x]]=d.support[x];auto it=groups.find(s);if(it==groups.end())continue;map<array<int,3>,int> lh;for(int k:it->second){auto &e=ds[k];pairs++;Basis b;int unique=0;for(int x=0;x<N;x++)if(d.n[x]==1&&e.n[transpose[x]]==1){unique++;Row r=sum(phase[d.unique[x]][x],shifted(phase[e.unique[transpose[x]]][transpose[x]],18));b.insert(r);}
Basis g=gauge(d,e);int nullity=36-b.rank;assert(nullity>=g.rank);for(Row r:g.rows)if(r.a|r.b){for(Row eq:b.rows){int dot=(__builtin_popcountll(r.a&eq.a)+__builtin_popcountll(r.b&eq.b)+2*(__builtin_popcountll(r.a&eq.b)+__builtin_popcountll(r.b&eq.a)))%3;assert(!dot);}}
if(nullity-g.rank==3)cout<<"literal residual "<<i<<","<<k<<" pass "<<literalresidual(d,e,b,g)<<"/27\n";hist[{d.type,e.type,nullity,g.rank}]++;lh[{e.type,nullity,g.rank}]++;if(nullity>g.rank)cout<<"residual "<<i<<","<<k<<" types "<<d.type<<","<<e.type<<" nullity "<<nullity<<" gauge "<<g.rank<<" unique "<<unique<<"\n";
}cout<<"W "<<i<<" type "<<d.type<<" pairs "<<it->second.size()<<" null/gauge";for(auto [k,v]:lh)cout<<" "<<k[0]<<","<<k[1]<<","<<k[2]<<":"<<v;cout<<endl;}
assert(pairs==131);cout<<"pairs "<<pairs<<"\n";for(auto [k,v]:hist)cout<<"hist "<<k[0]<<","<<k[1]<<","<<k[2]<<","<<k[3]<<" "<<v<<"\n";}
