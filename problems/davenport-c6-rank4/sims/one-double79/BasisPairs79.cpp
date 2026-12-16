// Exact all-basis contraction census, two shared projective lines.
#define main one_double_main
#include "ContractionOneDouble79.cpp"
#undef main
#include <map>
#include <cstring>
#include <fstream>
// Three bit planes encode coefficient vectors over F5. Every operation
// acts independently on each coefficient, no integer carries between lanes.
struct R5 {uint64_t a=0,b=0,c=0;uint64_t nz()const{return a|b|c;}int get(int i)const{return ((a>>i)&1)+2*((b>>i)&1)+4*((c>>i)&1);} R5 sh(int i)const{return {a<<i,b<<i,c<<i};}void put(int i,int v){assert(!get(i));a|=uint64_t(v&1)<<i;b|=uint64_t((v>>1)&1)<<i;c|=uint64_t((v>>2)&1)<<i;}};
R5 bor(R5 x,R5 y){return{x.a|y.a,x.b|y.b,x.c|y.c};}
R5 add5(R5 x,R5 y){uint64_t a=x.a^y.a,k=x.a&y.a,b=x.b^y.b,l=(x.b&y.b)|(k&b),c=x.c^y.c,m=(x.c&y.c)|(l&c);b^=k;c^=l;uint64_t sub=m|(c&(a|b)),p=sub&~a,q=p&~b;return{a^sub,b^p,c^sub^q};}
R5 scale5(R5 x,int k){switch(k){case 0:return {};case 1:return x;case 2:return add5(x,x);case 3:return add5(add5(x,x),x);case 4:{uint64_t s1=x.a&~x.b,s2=x.b&~x.a,s3=x.a&x.b,s4=x.c;return{s2|s4,s2|s3,s1};}default:abort();}}
struct FastLin{array<array<R5,5>,40> p{};uint64_t used=0;int rank=0;bool ok=true;bool add(R5 r){if(!ok)return false;while(r.nz()){int i=__builtin_ctzll(r.nz());if(i==40){ok=false;return false;}assert(i<40);int k=r.get(i);if((used>>i)&1)r=add5(r,p[i][5-k]);else{R5 t=scale5(r,inv[k]);used|=1ull<<i;++rank;for(int m=1;m<5;m++)p[i][m]=scale5(t,m);return true;}}return true;}Lin<40> convert()const{Lin<40>L;L.rank=rank;L.ok=ok;for(int i=0;i<40;i++)if((used>>i)&1)for(int j=0;j<=40;j++)L.p[i][j]=p[i][1].get(j);return L;}};
array<Vec,625> vec;array<array<R5,625>,4> cross;array<array<R5,625>,625> prod;
R5 bilbits(Vec a,Vec b){R5 r;for(int i=0;i<4;i++)for(int j=i;j<4;j++)r.put(pidx[i][j],(a[i]*b[j]+(i==j?0:a[j]*b[i]))%5);return r;}
void prep(){init();initm();for(int i=0;i<625;i++)vec[i]=dec(i);for(int i=0;i<4;i++)for(int v=0;v<625;v++)cross[i][v]=bilbits(e(i),vec[v]);for(int a=0;a<625;a++)for(int b=0;b<625;b++)prod[a][b]=bilbits(vec[a],vec[b]);for(int a=0;a<5;a++)for(int b=0;b<5;b++){R5 x,y;x.put(0,a);y.put(0,b);assert(add5(x,y).get(0)==(a+b)%5);assert(scale5(x,b).get(0)==a*b%5);}}
struct Equation {int kind,i,j,k,d,s;};
// partial systems group each row by the last B index it needs.
array<vector<Equation>,4> eqs;
void init_eq(){for(int i=0;i<4;i++)for(int j=0;j<4;j++)eqs[j].push_back({0,i,j,i^j,0,0});for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){auto[ii,jj]=pairidx(d,1^s^bit(d,k));eqs[max(ii,jj)].push_back({1,ii,jj,k,d,s});}for(int j=0;j<4;j++)for(int k=0;k<4;k++)eqs[3].push_back({2,0,j,k,0,0});int n=0;for(auto&v:eqs)n+=v.size();assert(n==56);}
R5 makerow(Equation z,const array<int,4>&B){R5 r;if(z.kind==0){r=cross[z.i][B[z.j]].sh(10*z.k);r.put(40,1);}else if(z.kind==1){auto[i,j]=pairidx(z.d,z.s);r.put(10*z.k+pidx[i][j],1);r=bor(r,prod[B[z.i]][B[z.j]].sh(10*(z.k^z.d)));r.put(40,1);}else{for(int s=0;s<4;s++)r=bor(r,cross[s][B[z.j^s]].sh(10*(z.k^s)));r.put(40,2);}return r;}
bool apply(FastLin&L,int k,const array<int,4>&B){for(auto z:eqs[k])if(!L.add(makerow(z,B)))return false;return true;}
// All-basis variants: no double-row-specific mixed-zero filter is used.
struct GeneralProjection{
 using R=array<uint8_t,69>;array<R,20> piv{};vector<R> dep;vector<Term> term;
 void add(R w){for(int i=0;i<20;i++)if(w[i]){int k=w[i];if(piv[i][i]){for(int j=i;j<69;j++)w[j]=(w[j]+25-k*piv[i][j])%5;}else{int m=inv[k];for(int j=i;j<69;j++)w[j]=w[j]*m%5;piv[i]=w;return;}}dep.push_back(w);}
 GeneralProjection(const Row&A,const Row&B){for(const Row&X:{A,B})for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++){R r{};tri(r,X[i],X[j],X[k]);r[20]=1;add(r);}for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){auto[i,j]=pairidx(d,s);auto[ii,jj]=pairidx(d,1^s^bit(d,k));for(int sw=0;sw<2;sw++){const Row&X=sw?B:A;const Row&Y=sw?A:B;R r{};tri(r,Y[i],Y[j],X[k]);r[20]=1;r[21+term.size()]=4;term.push_back({ii,jj,X[k^d]});add(r);}}assert(term.size()==48);}
 using D=Projection::D;vector<D> compress()const{vector<D> out;for(const R&r:dep){D d{r[20],{}};for(int k=0;k<48;k++)if(r[21+k])d.coeff.push_back({k,r[21+k]});if(d.rhs||!d.coeff.empty())out.push_back(move(d));}return out;}
};
Lin<16> generalC(const Zs&z,const GeneralProjection&pr,const vector<GeneralProjection::D>&dp){Lin<16>L;using R=Lin<16>::R;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=0;k<4;k++){R r{};for(int q=0;q<4;q++){r[4*j+q]=z[i][k][q];r[4*i+q]=f(-z[j][k][q]);}L.add(r);}if(!L.ok||L.rank==16)return L;array<Vec,48> t;for(int k=0;k<48;k++)t[k]=mv(z[pr.term[k].i],pr.term[k].x);for(auto&d:dp){R r{};r[16]=f(-d.rhs);for(auto[k,c]:d.coeff){int off=4*pr.term[k].j;for(int j=0;j<4;j++)r[off+j]=f(r[off+j]+c*t[k][j]);}if(!L.add(r))break;}return L;}
bool general_literal(const array<Row,3>&R,const Tensor&t){for(auto&X:R)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(ev(t,X[i],X[j],X[k])!=1)return false;for(int i=0;i<4;i++)for(int j=0;j<4;j++){if(ev(t,R[0][i],R[1][j],R[2][i^j])!=1)return false;for(int k=0;k<4;k++){int s=0;for(int h=0;h<4;h++)s+=ev(t,R[0][i^h],R[1][j^h],R[2][k^h]);if(s%5!=2)return false;}}for(int y=0;y<3;y++){int x=(y+1)%3,z=(y+2)%3;for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){auto[i,j]=pairidx(d,s);auto[ii,jj]=pairidx(d,1^s^bit(d,k));if((ev(t,R[x][i],R[x][j],R[y][k])+ev(t,R[z][ii],R[z][jj],R[y][k^d]))%5!=1)return false;}}return true;}
void extend_general(const Row&A,const Row&B,const GeneralProjection&pr,const vector<GeneralProjection::D>&dp,const Lin<40>::R&x,Stats&st){++st.z;Pattern P(-1);Zs z=decodeZ(x,P);auto rk=zrank(z,P);if(rk.rank!=4)return;++st.zrank;auto L=generalC(z,pr,dp);if(!L.ok)return;++st.cs;L.enumerate([&](const Lin<16>::R&v){++st.cv;Row C{};for(int i=0;i<4;i++)for(int k=0;k<4;k++)C[i][k]=v[4*i+k];if(!noopp(A,C)||!noopp(B,C)||rankrow(C)!=4)return;++st.row;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)if(meval(z[i],C[j],C[k])!=1)return;++st.g1;Frame F=frame(C);assert(F.r==4);Tensor t{};for(int n=0;n<20;n++){auto[i,j,k]=triples[n];t[n]=meval(z[i],C[j],C[k]);}array<Row,3> R{A,B,C};for(auto&X:R)for(auto&a:X)a=mv(F.inverse,a);for(int i=0;i<4;i++)for(int j=0;j<4;j++)for(int k=j;k<4;k++)if(ev(t,R[2][i],e(j),e(k))!=meval(z[i],C[j],C[k]))return;if(trank(t)!=4||!general_literal(R,t))return;++st.top;auto Q=centered(R,t);if(!Q.ok)return;uint64_t count=1;for(int j=Q.rank;j<4;j++)count*=5;st.center+=count;array<int,12> lab{};for(int i=0;i<4;i++){lab[i]=enc(A[i]);lab[4+i]=enc(B[i]);lab[8+i]=enc(C[i]);}st.labels.insert(lab);});}
// Global enumeration modulo low-index affine maps and row translations.
// A is a basis, B is a second basis.  C is represented by four contraction
// matrices (no assumption about C label coordinates in the initial screen).
array<int,625> typ;vector<int> typevec;
struct Sym {array<int,4> coord,idx;array<int,625> map;};
vector<Sym> syms;
int canonv(Vec v){sort(v.begin(),v.end(),greater<int>());return enc(v);}
bool allowed(int i){if(!i)return false;int n=0;for(int a:vec[i])n+=a!=0;if(n==1)for(int a:vec[i])if(a==4)return false;return true;}
void prep_orbits(){set<pair<int,int>> types;for(int i=1;i<625;i++)if(allowed(i)){int n=0;for(int a:vec[i])n+=a!=0;types.insert({n,canonv(vec[i])});}for(auto [n,v]:types)typevec.push_back(v);assert(typevec.size()==68);for(int i=1;i<625;i++)if(allowed(i)){int k=canonv(vec[i]);typ[i]=find(typevec.begin(),typevec.end(),k)-typevec.begin();assert(typ[i]<68);}array<int,4>a{0,1,2,3};do{Sym s;s.coord=a;for(int j=0;j<4;j++)s.idx[j]=a[j]^a[0];for(int i=0;i<625;i++){Vec v{};for(int j=0;j<4;j++)v[j]=vec[i][a[j]];s.map[i]=enc(v);}syms.push_back(s);}while(next_permutation(a.begin(),a.end()));}
Vec normal3(Vec a,Vec b,Vec c){Vec w{};for(int i=0;i<4;i++){array<int,3>j{};int n=0;for(int k=0;k<4;k++)if(k!=i)j[n++]=k;int x=j[0],y=j[1],z=j[2];w[i]=f((i&1?-1:1)*(a[x]*(b[y]*c[z]-b[z]*c[y])-a[y]*(b[x]*c[z]-b[z]*c[x])+a[z]*(b[x]*c[y]-b[y]*c[x])));}return w;}
int normid(Vec v){for(int a:v)if(a)return enc(timesv(v,inv[a]));return 0;}
// All last-stage rows have one B_3-dependent term in a block distinct from
// the other terms.  Precompute fixed parts and variable coefficient sources.
struct Last {R5 fixed;int typ,i,shift;};
vector<Last> last(const array<int,4>&B){vector<Last> out;for(auto q:eqs[3]){Last r{};if(q.kind==0){r.typ=0;r.i=q.i;r.shift=10*q.k;r.fixed.put(40,1);}else if(q.kind==1){r.typ=1;r.i=B[q.i];assert(q.j==3);r.shift=10*(q.k^q.d);auto[i,j]=pairidx(q.d,q.s);r.fixed.put(10*q.k+pidx[i][j],1);r.fixed.put(40,1);}else{r.typ=0;r.i=3^q.j;r.shift=10*(q.k^r.i);for(int s=0;s<4;s++)if((q.j^s)!=3)r.fixed=bor(r.fixed,cross[s][B[q.j^s]].sh(10*(q.k^s)));r.fixed.put(40,2);}out.push_back(r);}return out;}
bool finish(FastLin&L,const vector<Last>&v,int b){for(auto q:v){R5 r=bor(q.fixed,(q.typ?prod[q.i][b]:cross[q.i][b]).sh(q.shift));if(!L.add(r))return false;}return true;}
// The two symmetry filters below keep the lexicographically least tuple
// among the stabilizer of B0.  Prefix filters only reject if the first
// known differing entry is already smaller.
bool pre1(int b,const vector<const Sym*>&H){for(auto h:H)if(h->idx[1]==1&&h->map[b]<b)return false;return true;}
bool pre2(int b,int c,const vector<const Sym*>&H){for(auto h:H){if(h->idx[1]==3)continue;int x=h->map[h->idx[1]==1?b:c];if(x<b)return false;if(x==b&&h->idx[2]!=3&&h->map[h->idx[2]==1?b:c]<c)return false;}return true;}
bool canon(const array<int,4>&B,const vector<const Sym*>&H){for(auto h:H)for(int j=1;j<4;j++){int x=h->map[B[h->idx[j]]];if(x<B[j])return false;if(x>B[j])break;}return true;}
// Count exact screened B orbits, plus all prefix-pruned B matrices.  For
// any solution the normalization has at least one retained representative.
#ifndef BASIS_PAIRS_NO_MAIN
int main(int argc,char**argv){prep();init_eq();prep_orbits();int id=argc>1?stoi(argv[1]):0,lo=argc>2?stoi(argv[2]):1,hi=argc>3?stoi(argv[3]):625,mode=argc>4?stoi(argv[4]):0;if(id<0){for(int i=0;i<68;i++){auto x=vec[typevec[i]];cout<<i<<" "<<typevec[i]<<" "<<x[0]<<x[1]<<x[2]<<x[3]<<"\n";}return 0;}assert(id<68&&1<=lo&&lo<=hi&&hi<=625);array<int,4>B{typevec[id],0,0,0};vector<const Sym*>H;for(auto&s:syms)if(s.map[B[0]]==B[0])H.push_back(&s);vector<int> avail;for(int i=1;i<625;i++)if(allowed(i)&&typ[i]>=id)avail.push_back(i);array<vector<int>,625> outside;for(int a=1;a<625;a++)if(normid(vec[a])==a)for(int b:avail)if(dot(vec[a],vec[b]))outside[a].push_back(b);FastLin L;assert(apply(L,0,B));auto u0=L.used;auto r0=L.rank;uint64_t b1=0,b1dead=0,b2=0,b2dead=0,b3=0,canoncount=0,live=0;map<int,uint64_t> ranks;Stats st;Row A{e(0),e(1),e(2),e(3)};
for(int b:avail){if(b<lo||b>=hi||prop(vec[B[0]],vec[b])||!pre1(b,H))continue;B[1]=b;++b1;L.used=u0;L.rank=r0;L.ok=true;if(!apply(L,1,B)){++b1dead;continue;}uint64_t u1=L.used;int r1=L.rank;array<bool,625> span{};for(int x=0;x<5;x++)for(int y=0;y<5;y++)span[enc(plusv(timesv(vec[B[0]],x),vec[b],y))]=true;
for(int c:avail){if(span[c]||!pre2(b,c,H))continue;B[2]=c;++b2;L.used=u1;L.rank=r1;L.ok=true;if(!apply(L,2,B)){++b2dead;continue;}uint64_t u2=L.used;int r2=L.rank;auto eq=last(B);int n=normid(normal3(vec[B[0]],vec[b],vec[c]));assert(n);for(int d:outside[n]){B[3]=d;++b3;if(!canon(B,H))continue;++canoncount;L.used=u2;L.rank=r2;L.ok=true;if(!finish(L,eq,d))continue;++live;++ranks[L.rank];cout<<id<<" "<<B[0]<<" "<<B[1]<<" "<<B[2]<<" "<<B[3]<<" "<<L.rank<<"\n";if(mode){Row Br{vec[B[0]],vec[B[1]],vec[B[2]],vec[B[3]]};GeneralProjection pr(A,Br);auto dp=pr.compress();L.convert().enumerate([&](const auto&x){extend_general(A,Br,pr,dp,x,st);});}}}}
cerr<<"type "<<id<<" range "<<lo<<":"<<hi<<" B0 "<<B[0]<<" H "<<H.size()<<" avail "<<avail.size()<<" b1 "<<b1<<" dead1 "<<b1dead<<" b2 "<<b2<<" dead2 "<<b2dead<<" b3 "<<b3<<" canonical "<<canoncount<<" live "<<live<<" ranks";for(auto[r,n]:ranks)cerr<<" "<<r<<":"<<n;cerr<<"\n";if(mode)st.print();return 0;}

#endif
