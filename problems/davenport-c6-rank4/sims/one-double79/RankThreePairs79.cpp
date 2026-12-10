// Exact no-basis rank-three/second-row union-four contraction screen.
// A has rank 3; A_0,A_1,A_2=e0,e1,e2, A_3 determined by one of the
// projective S4 relation types. Translate an exterior B label to B_0=e3.
#define BASIS_PAIRS_NO_MAIN
#include "BasisPairs79.cpp"
array<array<bool,625>,625> compatible;
array<array<R5,625>,4> across;
array<array<R5,2>,4> apair;
vector<Vec> reltypes;
Row A;
void initrel(){set<Vec> types;for(int n=1;n<625;n++){Vec r=vec[n];int wt=0,sum=0;for(int x:r){wt+=x!=0;sum+=x;}if(wt<2||(wt==2&&sum%5))continue;Vec best{5,5,5,5};for(int c=1;c<5;c++){auto t=timesv(r,c);sort(t.begin(),t.end(),greater<int>());best=min(best,t);}types.insert(best);}for(auto v:types){reverse(v.begin(),v.end());reltypes.push_back(v);}assert(reltypes.size()==16);}
Row makeA(int id){auto r=reltypes[id];assert(r[3]);Vec w{};for(int i=0;i<3;i++)w[i]=f(-r[i]*inv[r[3]]);Row a{e(0),e(1),e(2),w};assert(validrow(a)&&rankrow(a)==3);return a;}
void prepA(int id){A=makeA(id);for(int i=0;i<4;i++)for(int j=0;j<625;j++)across[i][j]=bilbits(A[i],vec[j]);for(int d=1;d<4;d++)for(int s=0;s<2;s++){auto[i,j]=pairidx(d,s);apair[d][s]=bilbits(A[i],A[j]);}}
R5 make_row3(Equation z,const array<int,4>&B){R5 r;if(z.kind==0){r=across[z.i][B[z.j]].sh(10*z.k);r.put(40,1);}else if(z.kind==1){r=apair[z.d][z.s].sh(10*z.k);r=bor(r,prod[B[z.i]][B[z.j]].sh(10*(z.k^z.d)));r.put(40,1);}else{for(int s=0;s<4;s++)r=bor(r,across[s][B[z.j^s]].sh(10*(z.k^s)));r.put(40,2);}return r;}
bool apply3(FastLin&L,int k,const array<int,4>&B){for(auto z:eqs[k])if(!L.add(make_row3(z,B)))return false;return true;}
vector<Last> last3(const array<int,4>&B){vector<Last> out;for(auto q:eqs[3]){Last r{};if(q.kind==0){r.typ=0;r.i=q.i;r.shift=10*q.k;r.fixed.put(40,1);}else if(q.kind==1){r.typ=1;r.i=B[q.i];assert(q.j==3);r.shift=10*(q.k^q.d);r.fixed=apair[q.d][q.s].sh(10*q.k);r.fixed.put(40,1);}else{r.typ=0;r.i=3^q.j;r.shift=10*(q.k^r.i);for(int s=0;s<4;s++)if((q.j^s)!=3)r.fixed=bor(r.fixed,across[s][B[q.j^s]].sh(10*(q.k^s)));r.fixed.put(40,2);}out.push_back(r);}return out;}
bool finish3(FastLin&L,const vector<Last>&v,int b){for(auto q:v){R5 r=bor(q.fixed,(q.typ?prod[q.i][b]:across[q.i][b]).sh(q.shift));if(!L.add(r))return false;}return true;}
vector<Sym> prepAorbits(){vector<Sym> v;array<int,4>p{0,1,2,3};do{Row b{A[p[0]],A[p[1]],A[p[2]],e(3)};if(rankrow(b)!=4)continue;Frame F=frame(b);if(mv(F.inverse,A[p[3]])!=A[3])continue;Sym s;s.coord=p;for(int i=0;i<4;i++)s.idx[i]=p[i]^p[0];for(int i=0;i<625;i++)s.map[i]=enc(mv(F.inverse,vec[i]));v.push_back(s);}while(next_permutation(p.begin(),p.end()));return v;}
bool compat3(int a,int b,int c){return compatible[a][b]&&compatible[a][c]&&compatible[b][c]&&!(a==b&&b==c);}
bool compat4(const array<int,4>&B){int eq=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){if(!compatible[B[i]][B[j]])return false;eq+=B[i]==B[j];}return eq<=1;}
#ifndef RANK_THREE_PAIRS_NO_MAIN
int main(int argc,char**argv){prep();init_eq();initrel();for(int i=1;i<625;i++)for(int j=1;j<625;j++)compatible[i][j]=(i==j||!prop(vec[i],vec[j]));int id=argc>1?stoi(argv[1]):0,lo=argc>2?stoi(argv[2]):1,hi=argc>3?stoi(argv[3]):625;if(id<0){for(int i=0;i<16;i++){auto r=reltypes[i];auto a=makeA(i);cout<<i;for(int x:r)cout<<" "<<x;cout<<" A3 "<<enc(a[3])<<"\n";}return 0;}assert(id<16&&1<=lo&&lo<=hi&&hi<=625);prepA(id);auto sym=prepAorbits();vector<const Sym*>H;for(auto&s:sym)H.push_back(&s);array<int,4>B{enc(e(3)),0,0,0};vector<int> avail;for(int i=1;i<625;i++){bool ok=true;for(auto a:A)if(plusv(a,vec[i])==Vec{})ok=false;if(ok)avail.push_back(i);}array<vector<int>,625> inside;inside[0]=avail;for(int a=1;a<625;a++)if(normid(vec[a])==a)for(int b:avail)if(!dot(vec[a],vec[b]))inside[a].push_back(b);FastLin L;assert(apply3(L,0,B));auto u0=L.used;auto r0=L.rank;uint64_t b1=0,b1dead=0,b2=0,b2dead=0,b3=0,canoncount=0,live=0;map<int,uint64_t> ranks,branks;
for(int b:avail){if(b<lo||b>=hi||!compatible[B[0]][b]||!pre1(b,H))continue;B[1]=b;++b1;L.used=u0;L.rank=r0;L.ok=true;if(!apply3(L,1,B)){++b1dead;continue;}uint64_t u1=L.used;int r1=L.rank;
for(int c:avail){if(!compat3(B[0],b,c)||!pre2(b,c,H))continue;B[2]=c;++b2;L.used=u1;L.rank=r1;L.ok=true;if(!apply3(L,2,B)){++b2dead;continue;}uint64_t u2=L.used;int r2=L.rank;auto eq=last3(B);int n=normid(normal3(vec[B[0]],vec[b],vec[c]));for(int d:inside[n]){B[3]=d;if(!compat4(B))continue;++b3;if(!canon(B,H))continue;++canoncount;L.used=u2;L.rank=r2;L.ok=true;if(!finish3(L,eq,d))continue;++live;++ranks[L.rank];Row Br{vec[B[0]],vec[B[1]],vec[B[2]],vec[B[3]]};int rr=rankrow(Br);assert(rr==2||rr==3);++branks[rr];cout<<id<<" "<<B[0]<<" "<<B[1]<<" "<<B[2]<<" "<<B[3]<<" "<<L.rank<<"\n";}}}
cerr<<"relation "<<id<<" range "<<lo<<":"<<hi<<" A3 "<<enc(A[3])<<" H "<<H.size()<<" avail "<<avail.size()<<" b1 "<<b1<<" dead1 "<<b1dead<<" b2 "<<b2<<" dead2 "<<b2dead<<" b3 "<<b3<<" canonical "<<canoncount<<" live "<<live<<" ranks";for(auto[r,n]:ranks)cerr<<" "<<r<<":"<<n;cerr<<" B ranks";for(auto[r,n]:branks)cerr<<" "<<r<<":"<<n;cerr<<"\n";return 0;}
#endif
