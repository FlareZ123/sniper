#define main fourier54_main
#include "AUTernaryFourier54.cpp"
#undef main
#include <bitset>
using Mask=bitset<729>;
int pplus[729][729],pneg[729];
int pairenc(int a,int b){return a+27*b;}
int pairmul(int x,int a){return pairenc(mul(x%27,a),mul(x/27,a));}
int pow3(int a,int j){for(int i=0;i<j;i++)a=mul(mul(a,a),a);return a;}
int chi(int a){if(!a)return 0;int b=1;for(int i=0;i<13;i++)b=mul(b,a);assert(b==1||b==2);return b;}
struct R2{int c,c3;int apply(int a,int b){return pairenc(add(a,mul(c,b)),negv[add(a,mul(c3,b))]);}int back(int v){int a=v%27,b=negv[v/27];int y=mul(add(b,negv[a]),inv[add(c3,negv[c])]);return pairenc(add(a,negv[mul(c,y)]),y);}};
R2 Rmake(int p,int q){int d=negv[p],e=negv[q];int c3=mul(add(d,negv[pow3(d,1)]),inv[add(pow3(e,1),negv[e])]);int c=pow3(c3,2);assert(c!=c3);return {c,c3};}
int trfield(int a){int r=add(add(a,pow3(a,1)),pow3(a,2));assert(r<3);return r;}
M tracegram(){M T{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)T[j]+=I[i]*trfield(mul(I[i],I[j]));assert(invert(T));return T;}
struct Tri{int a,b;M cross;};
struct LocalCase{Tri P,Q,B;};
LocalCase makecase(const Diag& d,const Diag& e,Row r){M T=tracegram(),Ti=minv(T);M p=mm(mm(Ti,d.p),T),q=mm(mm(Ti,d.q),T);M b=tr(e.q);assert(p==field(p[0])&&q==field(q[0])&&b==field(b[0]));return {{p[0],3,mm(Ti,decodepart(r,0))},{q[0],9,mm(Ti,decodepart(r,1))},{9,b[0],mm(Ti,tr(decodepart(r,3)))}};}
vector<array<int,3>> pg(){vector<array<int,3>> v;for(int x=1;x<27;x++)if(x<negv[x])v.push_back({dig[x][0],dig[x][1],dig[x][2]});return v;}
struct LocalOracle{
 LocalCase c;R2 RH,RL;int h;array<int,729> J,K;array<Mask,27> good;vector<array<Mask,729>> domain;array<int,27> qv;array<const Mask*,27> dom{};vector<int> rep;int good0;long tested=0,nonempty=0,feasible=0,nodes=0;
 LocalOracle(LocalCase cc,int hh):c(cc),RH(Rmake(c.P.b,c.Q.b)),RL(Rmake(c.P.a,c.Q.a)),h(hh){
  int sa=c.B.a,sb=c.B.b,bc=ap(c.B.cross,h);array<int,9> spanA{},spanB{},spanK{};for(int x=0;x<9;x++){int u=x%3,v=x/3;spanA[x]=add(u,mul(v,sa));spanB[x]=mul(h,add(u,mul(v,sb)));spanK[x]=mul(v,bc);}array<int,729> seen{};
  for(int x=0;x<9;x++)for(int y=0;y<9;y++)for(int z=0;z<9;z++){int lower=pairenc(add(spanB[y],negv[mul(c.P.b,spanB[x])]),add(spanB[z],negv[mul(c.Q.b,spanB[x])]));assert(!seen[lower]++);J[lower]=RL.apply(add(spanA[y],negv[mul(c.P.a,spanA[x])]),add(spanA[z],negv[mul(c.Q.a,spanA[x])]));K[lower]=RL.apply(add(add(spanK[y],negv[mul(c.P.a,spanK[x])]),negv[ap(c.P.cross,spanB[x])]),add(add(spanK[z],negv[mul(c.Q.a,spanK[x])]),negv[ap(c.Q.cross,spanB[x])]));}
  for(int s=0;s<27;s++){good[s].set();for(auto r:pg()){int pa=add(r[1],negv[mul(r[0],c.P.a)]),qa=add(r[2],negv[mul(r[0],c.Q.a)]),pb=add(r[1],negv[mul(r[0],c.P.b)]),qb=add(r[2],negv[mul(r[0],c.Q.b)]);int f=RL.apply(pa,qa);for(int y=0;y<27;y++){int l=pairenc(mul(pb,y),mul(qb,y));int ex=RL.apply(negv[mul(r[0],ap(c.P.cross,y))],negv[mul(r[0],ap(c.Q.cross,y))]);int off=pplus[ex][pneg[pplus[pairmul(J[l],s)][K[l]]]];for(int x=0;x<27;x++)good[s].reset(pplus[off][pairmul(f,x)]);}}}
  good0=good[0].count();domain.resize(27);for(int s=1;s<27;s++)if(s<negv[s]){rep.push_back(s);for(int r=0;r<729;r++)for(int d=0;d<729;d++)if(good[s][pplus[r][d]]&&good[negv[s]][pplus[r][pneg[d]]])domain[s][r].set(d);}
 }
 bool check(int Z){tested++;for(int s:rep){int off=pplus[Z][pneg[qv[s]]];dom[s]=&domain[s][off];if(dom[s]->none())return false;}nonempty++;
  // Choose independent basis greedily by domain size. Extend using exact all-vector constraints.
  vector<int> ord=rep;sort(ord.begin(),ord.end(),[&](int a,int b){return dom[a]->count()<dom[b]->count();});int a=ord[0],b=0,c0=0;for(int x:ord)if(x!=a){b=x;break;}set<int> span;for(int i=0;i<3;i++)for(int j=0;j<3;j++)span.insert(add(sc[i][a],sc[j][b]));for(int x:ord)if(!span.count(x)){c0=x;break;}assert(c0);
  auto accept=[&](int s,int d){if(s>negv[s]){s=negv[s];d=pneg[d];}return (*dom[s])[d];};
  int ab=add(a,b),am=add(a,negv[b]);for(int A=dom[a]->_Find_first();A<729;A=dom[a]->_Find_next(A))for(int B=dom[b]->_Find_first();B<729;B=dom[b]->_Find_next(B)){if(!accept(ab,pplus[A][B])||!accept(am,pplus[A][pneg[B]]))continue;nodes++;
   array<int,9> xs{},vs{};for(int i=0;i<3;i++)for(int j=0;j<3;j++){xs[i*3+j]=add(sc[i][a],sc[j][b]);vs[i*3+j]=pplus[i==0?0:i==1?A:pneg[A]][j==0?0:j==1?B:pneg[B]];}
   for(int C=dom[c0]->_Find_first();C<729;C=dom[c0]->_Find_next(C)){bool ok=true;for(int i=1;i<9;i++)if(!accept(add(c0,xs[i]),pplus[C][vs[i]])){ok=false;break;}if(ok){feasible++;return true;}}
  }return false;
 }
 bool testX(int a,int b,int j,int k){for(int s:rep){int raw=RH.back(pairenc(mul(a,pow3(s,j)),mul(b,pow3(s,k))));qv[s]=pairmul(J[raw],s);}for(int z=good[0]._Find_first();z<729;z=good[0]._Find_next(z))if(check(z))return true;return false;}
};
void initpairs(){for(int a=0;a<729;a++){pneg[a]=pairenc(negv[a%27],negv[a/27]);for(int b=0;b<729;b++)pplus[a][b]=pairenc(add(a%27,b%27),add(a/27,b/27));}}
// Remaining common-field diagonals, in mutually trace-dual field coordinates.
int diffpow(int t,int i){return add(pow3(t,i),negv[t]);}
M linpol(int a,int b,int j){return {add(a,b),add(mul(a,3),mul(b,pow3(3,j))),add(mul(a,9),mul(b,pow3(9,j)))};}
int fpow(int a,int n){int b=1;for(;n;n>>=1,a=mul(a,a))if(n&1)b=mul(a,b);return b;}
using Quad=array<int,4>;
LocalCase common(int typ,Quad v){int a=v[0],b=v[1],c=v[2],d=v[3];auto E=[&](int t){if(typ==1)return linpol(mul(a,diffpow(t,1)),mul(b,diffpow(t,1)),2);return field(add(mul(a,diffpow(t,1)),mul(b,diffpow(t,2))));};auto Gadj=[&](int t){if(typ==1){int c0=mul(c,diffpow(t,2)),d0=mul(d,diffpow(t,2));return linpol(c0,pow3(d0,2),2);}return field(add(mul(c,diffpow(t,1)),mul(d,diffpow(t,2))));};return {{3,3,E(3)},{9,9,E(9)},{9,9,Gadj(9)}};}
vector<Quad> commonorbits(int ty){set<Quad> allowed;vector<int> squares;for(int z=1;z<27;z++)if(chi(z)==1)squares.push_back(z);assert(squares.size()==13);
 if(ty==1){map<array<int,13>,vector<pair<int,int>>> hists;for(int a=0;a<27;a++)for(int b=0;b<27;b++)if(a||b){array<int,13> h{};for(int j=0;j<13;j++){int z=squares[j];h[j]=add(mul(a,z),mul(b,fpow(z,4)));}sort(h.begin(),h.end());hists[h].push_back({a,b});}assert(hists.size()==41);for(auto &[h,v]:hists)for(auto [b,a]:v)for(auto [A,B]:v)allowed.insert({a,b,negv[pow3(A,2)],negv[pow3(B,2)]});assert(allowed.size()==14534);}
 else {for(int a=1;a<27;a++)for(int b=1;b<27;b++)for(int z:squares){int A=mul(a,z),D=mul(b,fpow(z,4));allowed.insert({a,b,negv[pow3(D,1)],negv[pow3(A,2)]});}assert(allowed.size()==8788);}
 int p=3;assert(fpow(p,13)!=1&&fpow(p,2)!=1);set<Quad> done;vector<Quad> reps0;for(Quad q:allowed)if(done.insert(q).second){reps0.push_back(q);vector<Quad> queue{q};for(size_t k=0;k<queue.size();k++){auto [a,b,c,d]=queue[k];vector<Quad> next;if(ty==1){next={{mul(a,fpow(p,2)),mul(b,fpow(p,20)),c,d},{a,b,mul(c,fpow(p,8)),mul(d,fpow(p,6))},{mul(a,p),mul(b,p),mul(c,p),mul(d,fpow(p,3))},{mul(a,inv[p]),mul(b,fpow(p,17)),mul(c,inv[p]),mul(d,inv[p])}};}else{next={{mul(a,fpow(p,2)),mul(b,fpow(p,8)),c,d},{a,b,mul(c,fpow(p,2)),mul(d,fpow(p,8))},{mul(a,p),mul(b,p),mul(c,p),mul(d,p)}};}next.push_back({pow3(a,1),pow3(b,1),pow3(c,1),pow3(d,1)});for(Quad r:next){assert(allowed.count(r));if(done.insert(r).second)queue.push_back(r);}}cout<<"common orbit "<<ty<<" "<<q[0]<<","<<q[1]<<","<<q[2]<<","<<q[3]<<" size "<<queue.size()<<endl;}
 assert(done==allowed);assert(reps0.size()==(ty==1?7:2));return reps0;}
Row reduce(Row r,const Basis& g){for(int j=0;j<36;j++)if((g.rows[j].a|g.rows[j].b)&&((r.a|r.b)>>j&1))r=sum(r,(r.a>>j&1)?neg(g.rows[j]):g.rows[j]);return r;}
Row transform(Row r,int a,int b){M S=tr(field(a)),T=field(b),Ti=minv(T),ST=tr(S),TiT=tr(Ti);return sum(encodepair(mm(mm(S,decodepart(r,0)),Ti),mm(mm(S,decodepart(r,1)),Ti)),shifted(encodepair(mm(mm(TiT,decodepart(r,2)),ST),mm(mm(TiT,decodepart(r,3)),ST)),18));}
LocalCase noncommon(){assert(ds.size()==471);const Diag &d=ds[3];assert(enc(d.p)==2475&&enc(d.q)==14506);string s(N,'0');for(int x=0;x<N;x++)s[transpose[x]]=d.support[x];set<int> others;for(int k=0;k<(int)ds.size();k++){auto &e=ds[k];if(e.support!=s)continue;Basis b;for(int x=0;x<N;x++)if(d.n[x]==1&&e.n[transpose[x]]==1)b.insert(sum(phase[d.unique[x]][x],shifted(phase[e.unique[transpose[x]]][transpose[x]],18)));Basis g=gauge(d,e);if(36-b.rank-g.rank==3)others.insert(k);}
 assert(others.size()==13&&others.count(3));map<int,int> lookup;for(int i=0;i<(int)ds.size();i++)lookup[key(ds[i].p,ds[i].q)]=i;set<int> orb;for(int a=1;a<27;a++){M ai=minv(lin(d,a));orb.insert(lookup.at(key(mm(lin(d,mul(3,a)),ai),mm(lin(d,mul(9,a)),ai))));}assert(orb==others);
 Basis b;for(int x=0;x<N;x++)if(d.n[x]==1&&d.n[transpose[x]]==1)b.insert(sum(phase[d.unique[x]][x],shifted(phase[d.unique[transpose[x]]][transpose[x]],18)));Basis g=gauge(d,d);auto qq=quotient(b,g);assert(qq.size()==3);set<pair<U64,U64>> ss;for(int a=1;a<27;a++)for(int bb=1;bb<27;bb++){Row r=reduce(transform(qq[0],a,bb),g);for(Row eq:b.rows)assert(dot(r,eq)==0);assert(r.a|r.b);ss.insert({r.a,r.b});}assert(ss.size()==26);cout<<"noncommon diagonal orbit "<<orb.size()<<" nonzero extension orbit "<<ss.size()<<endl;return makecase(d,d,qq[0]);}
void runlocal(LocalCase lc, const vector<int>& hs){vector<Quad> cand;for(int a=1;a<27;a++)for(int b=1;b<27;b++)if(chi(a)==chi(b))for(int j=0;j<3;j++)for(int k=0;k<3;k++)cand.push_back({a,b,j,k});assert(cand.size()==3042);for(int h:hs){LocalOracle o(lc,h);vector<Quad> next;for(auto x:cand)if(o.testX(x[0],x[1],x[2],x[3]))next.push_back(x);cout<<"h "<<h<<" G0 "<<o.good0<<" candidates "<<cand.size()<<" pass "<<next.size()<<" tested "<<o.tested<<" nodes "<<o.nodes<<endl;cand.swap(next);if(cand.empty())break;}assert(cand.empty());}
int main(int argc,char**argv){prepare();build();initpairs();if(argc==1||string(argv[1])=="noncommon")runlocal(noncommon(),{1,3});if(argc==1||string(argv[1])=="common")for(int ty=1;ty<=2;ty++)for(Quad q:commonorbits(ty)){cout<<"common case "<<ty<<" "<<q[0]<<","<<q[1]<<","<<q[2]<<","<<q[3]<<endl;runlocal(common(ty,q),{1});}cout<<"PASS selected nonsplit cases"<<endl;}
