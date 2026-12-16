// Exact all-center cycle certificate. See proof for the monotone reductions.
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <set>
#include <map>
#include <tuple>
#include <algorithm>
using namespace std;
using U=uint64_t;
U bit(int x,int y){return 1ULL<<(8*(x&7)+(y&7));}
U add(U a,U b){U z=0;while(a){int p=__builtin_ctzll(a);a&=a-1;U c=b;while(c){int q=__builtin_ctzll(c);c&=c-1;z|=bit((p>>3)+(q>>3),(p&7)+(q&7));}}return z;}
struct State{U a,b;int cap;bool operator<(const State&o)const{return tie(a,b,cap)<tie(o.a,o.b,o.cap);}int par()const{return (__builtin_ctzll(a)>>3)&1;}};
vector<State> closure(State base,vector<array<U,2>> gen){vector<State> q{base};set<State>S{base};for(size_t h=0;h<q.size();h++){auto s=q[h];for(auto g:gen){State t{add(s.a,g[0]),add(s.b,g[1]),min(3,s.cap+1)};if(S.insert(t).second)q.push_back(t);}}return q;}
vector<State> minimal(const vector<State>&X){vector<State> Y;for(auto s:X){bool dominated=false;for(auto t:X)if(s.cap==t.cap&&s.par()==t.par()&&(t.a&s.a)==t.a&&(t.b&s.b)==t.b&&(t.a!=s.a||t.b!=s.b)){dominated=true;break;}if(!dominated)Y.push_back(s);}return Y;}
uint8_t one(U a){uint8_t m=0;while(a){int p=__builtin_ctzll(a);a&=a-1;if(p&7){cerr<<"not one dimensional\n";exit(1);}m|=1<<(p>>3);}return m;}
uint8_t plus1(int a,int b){int m=0;for(int x=0;x<8;x++)if(a>>x&1)for(int y=0;y<8;y++)if(b>>y&1)m|=1<<((x+y)&7);return m;}
U outer(int a,int b){U m=0;for(int x=0;x<8;x++)if(a>>x&1)for(int y=0;y<8;y++)if(b>>y&1)m|=bit(x,y);return m;}
U center(U A,U B,int V,int t){U m=0;while(A){int p=__builtin_ctzll(A);A&=A-1;U b=B;while(b){int q=__builtin_ctzll(b);b&=b-1;if(V>>((t-(p>>3)-(q>>3))&7)&1)m|=bit(p&7,q&7);}}return m;}
U reflect(U m,int t,int u){U z=0;while(m){int p=__builtin_ctzll(m);m&=m-1;z|=bit(t-(p>>3),u-(p&7));}return z;}
U transpose(U m){U z=0;while(m){int p=__builtin_ctzll(m);m&=m-1;z|=bit(p&7,p>>3);}return z;}
U project(U m,int coordinate){U z=0;while(m){int p=__builtin_ctzll(m);m&=m-1;z|=bit(coordinate?(p&7):(p>>3),0);}return z;}
int sumcos(U m){int p=__builtin_ctzll(m);return (p>>3)+(p&7);}
// pairs order 01,03,02,13,12,23; center 0, neighbors 1,3, free 2.
const int I[]={0,0,0,1,1,2},J[]={1,3,2,3,2,3};
bool legal(const State&a,const State&b,const State&c,const State&d,const State&e,const State&f){const State* E[]={&a,&b,&c,&d,&e,&f};int p[4]={};for(int i=0;i<6;i++)p[I[i]]^=E[i]->par(),p[J[i]]^=E[i]->par();for(int x:p)if(x!=1)return false;for(int s=1;s<8;s++){int n=0;for(int i=0;i<6;i++)if(((s>>I[i])^(s>>J[i]))&1)n+=E[i]->cap;if(n<3)return false;}return true;}
// Actual spin masks (not normalized). Adjacent bundles: free, H_iH_j=01,10.
// Diagonal bundles: free, four H_iH_j masks with center i, four with center j.
struct Full{array<U,9> m{};array<U,2> cons{};int cap=0;bool operator<(const Full&o)const{return tie(m,cap)<tie(o.m,o.cap);}int par()const{return (__builtin_ctzll(m[0])>>3)&1;}};
vector<Full> fullclosure(bool diagonal,U P,U N,U F,U S,U SF){
 int k=diagonal?9:3;Full base;for(int i=0;i<k;i++)base.m[i]=diagonal?1:P;base.cap=diagonal?0:1;base.cons={1,1};vector<Full> gen;
 for(U x:{P,N}){Full g;for(int i=0;i<k;i++)g.m[i]=x;g.cons={S,S};gen.push_back(g);}
 if(diagonal){for(int i=0;i<4;i++){Full g;g.m.fill(N);g.m[1+i]=bit(-1,1);g.m[5+i]=bit(1,-1);g.cons={S,S};g.cons[1-i/2]=SF;gen.push_back(g);}}
 else{for(int i=1;i<=2;i++){Full g;for(int j=0;j<3;j++)g.m[j]=P;g.m[i]=F;g.cons={S,S};gen.push_back(g);}}
 vector<Full> q{base};set<Full>T{base};for(size_t h=0;h<q.size();h++){auto s=q[h];for(auto g:gen){Full t;for(int i=0;i<k;i++)t.m[i]=add(s.m[i],g.m[i]);for(int i=0;i<2;i++)t.cons[i]=add(s.cons[i],g.cons[i]);t.cap=min(3,s.cap+1);if(T.insert(t).second)q.push_back(t);}}return q;
}
vector<Full> fullminimal(const vector<Full>&X,int k){vector<Full> Y;for(auto s:X){bool dominated=false;for(auto t:X){if(s.cap!=t.cap||s.par()!=t.par())continue;bool ok=true,strict=false;for(int i=0;i<k;i++)if((s.m[i]&t.m[i])!=t.m[i]){ok=false;break;}else if(s.m[i]!=t.m[i])strict=true;if(ok&&strict){dominated=true;break;}}if(!dominated)Y.push_back(s);}return Y;}
// projection used at the first (minority center 0) conservative test.
State proj(const Full&s,int role){if(role==0)return {s.m[2],s.m[1],s.cap};if(role==1)return {s.cons[0],s.cons[1],s.cap};if(role==2)return {s.m[0],s.m[0],s.cap};U m=project(s.m[0],role==3?0:1);return {m,m,s.cap};}
vector<vector<int>> refs(const vector<State>&coarse,const vector<Full>&full,int role){vector<vector<int>> R(coarse.size());for(int i=0;i<(int)coarse.size();i++)for(int j=0;j<(int)full.size();j++){auto s=coarse[i],t=proj(full[j],role);if(s.cap==t.cap&&(s.a&t.a)==s.a&&(s.b&t.b)==s.b)R[i].push_back(j);} // verify every full projection is covered
 for(int j=0;j<(int)full.size();j++){bool found=false;for(auto&r:R)if(find(r.begin(),r.end(),j)!=r.end()){found=true;break;}if(!found){cerr<<"UNCOVERED projection role "<<role<<"\n";exit(1);}}
 return R;}
int idx(int i,int j){if(i>j)swap(i,j);for(int k=0;k<6;k++)if(I[k]==i&&J[k]==j)return k;abort();}
U bundle(const array<const Full*,6>&E,int i,int j,int center,int H){int k=idx(i,j);auto s=E[k];int h1=(H>>I[k])&1,h2=(H>>J[k])&1;U m=s->m[0];if(center==i||center==j){if((i^j)&1){if(h1==h2)abort();m=s->m[h1?2:1];}else m=s->m[(center==I[k]?1:5)+2*h1+h2];}return i<j?m:transpose(m);}
const int L[]={1, (1<<2)|(1<<6),1|(1<<4)};
bool fullsolve(const array<const Full*,6>&E,const array<int,4>&l,int pat,int bz){
 int cos=0;for(auto s:E)cos+=sumcos(s->m[0]);for(int x:l)if(x==1)cos+=2;if((cos&3)!=2)return true; // inconsistent total parity, outside hypothesis
 const int B[]={1,pat&1,bz,(pat>>1)&1};
 for(int v=0;v<4;v++){int z=v^2,u=(v+1)&3,w=(v+3)&3;
  // Complementary triangle support independent of high sectors.
  U d=bundle(E,u,w,v,0),e=bundle(E,u,z,v,0),f=bundle(E,w,z,v,0);array<U,8> R{};
  for(U x=d;x;x&=x-1){int p=__builtin_ctzll(x);for(U y=e;y;y&=y-1){int q=__builtin_ctzll(y);for(U z0=f;z0;z0&=z0-1){int r=__builtin_ctzll(z0);int a=((p>>3)+(q>>3))&7,b=((p&7)+(r>>3))&7,c=((q&7)+(r&7))&7;for(int i=0;i<8;i++)if(L[l[u]]>>i&1)for(int j=0;j<8;j++)if(L[l[w]]>>j&1)for(int k=0;k<8;k++)if(L[l[z]]>>k&1)R[(a+i)&7]|=bit(b+j,c+k);}}}
  for(int h=0;h<2;h++)for(int hz=0;hz<2;hz++){int H=(h<<v)|((1-h)<<u)|((1-h)<<w)|(hz<<z);int t[4];for(int i=0;i<4;i++)t[i]=((i==z?-1:1)*(1-4*(B[i]^((H>>i)&1))))&7;U A=bundle(E,v,u,v,H),BB=bundle(E,v,w,v,H),C=bundle(E,v,z,v,H);
   for(U x=A;x;x&=x-1){int p=__builtin_ctzll(x);for(U y=BB;y;y&=y-1){int q=__builtin_ctzll(y);for(U z0=C;z0;z0&=z0-1){int r=__builtin_ctzll(z0);if(!(L[l[v]]>>((t[v]-(p>>3)-(q>>3)-(r>>3))&7)&1))continue;if(R[(t[u]-(p&7))&7]&bit(t[w]-(q&7),t[z]-(r&7)))return true;}}}
  }
 }
 return false;
}
int main(){U P=bit(1,1)|bit(-1,-1),N=bit(1,-1)|bit(-1,1),F=bit(-1,-1),S=bit(1,0)|bit(-1,0),SF=bit(-1,0);
 auto AA=closure({P,P,1},{{P,P},{N,N},{F,P},{P,F}}),BB=closure({1,1,0},{{S,S},{SF,S},{S,SF}}),CC=closure({1,1,0},{{P,P},{N,N}}),DD=closure({S,S,1},{{S,S}});
 auto A=minimal(AA),B=minimal(BB),C=minimal(CC),D=minimal(DD);cout<<"closure/minimal "<<AA.size()<<"/"<<A.size()<<" "<<BB.size()<<"/"<<B.size()<<" "<<CC.size()<<"/"<<C.size()<<" "<<DD.size()<<"/"<<D.size()<<endl;
 auto af=fullclosure(false,P,N,F,S,SF),df=fullclosure(true,P,N,F,S,SF);auto AF=fullminimal(af,3),DF=fullminimal(df,9);cout<<"actual full closure/minimal "<<af.size()<<"/"<<AF.size()<<" "<<df.size()<<"/"<<DF.size()<<endl;
 auto AR=refs(A,AF,0),BR=refs(B,DF,1),CR=refs(C,DF,2),DR=refs(D,AF,3),ER=refs(D,AF,4);
 // Q: residual possible spins at neighbors, with opposite (free) vertex ignored.
 struct Rest{int c,d,e;array<array<U,4>,9> R;};vector<Rest> rs;
 for(int ci=0;ci<(int)C.size();ci++)for(int di=0;di<(int)D.size();di++)for(int ei=0;ei<(int)D.size();ei++){
  Rest r{ci,di,ei,{}};for(int l=0;l<3;l++)for(int k=0;k<3;k++){
   U q=add(C[ci].a,outer(plus1(one(D[di].a),L[l]),plus1(one(D[ei].a),L[k])));
   for(int a=0;a<4;a++)r.R[3*l+k][a]=reflect(q,1+4*(a&1),1+4*((a>>1)&1));
  }rs.push_back(r);
 }
 long long eligible=0,tests=0,bad=0,refinements=0,fail=0;bool first=true;
 for(int ai=0;ai<(int)A.size();ai++)for(int aj=0;aj<(int)A.size();aj++)for(int bi=0;bi<(int)B.size();bi++){
  auto a=A[ai],b=A[aj],c=B[bi];array<U,3> R0{},R1{};for(int l=0;l<3;l++){R0[l]=center(a.a,b.a,plus1(one(c.a),L[l]),1);R1[l]=center(a.b,b.b,plus1(one(c.b),L[l]),5);}
  for(const auto&r:rs){if(!legal(a,b,c,C[r.c],D[r.d],D[r.e]))continue;eligible++;
   for(int lv=0;lv<3;lv++)for(int j=0;j<9;j++)for(int pat=0;pat<4;pat++){
    tests++;if((R0[lv]&r.R[j][pat])||(R1[lv]&r.R[j][pat^3]))continue;bad++;
    for(int aa:AR[ai])for(int bb:AR[aj])for(int cc:BR[bi])for(int dd:CR[r.c])for(int ee:DR[r.d])for(int ff:ER[r.e])for(int lz=0;lz<3;lz++)for(int bz=0;bz<2;bz++){
     refinements++;array<const Full*,6>E{&AF[aa],&AF[bb],&DF[cc],&DF[dd],&AF[ee],&AF[ff]};array<int,4>l{lv,j/3,lz,j%3};if(!fullsolve(E,l,pat,bz)){fail++;if(first){first=false;cout<<"FIRST FAIL B "<<pat<<" "<<bz<<" loops "<<lv<<" "<<j/3<<" "<<lz<<" "<<j%3<<" profiles "<<aa<<" "<<bb<<" "<<cc<<" "<<dd<<" "<<ee<<" "<<ff<<endl;for(auto s:E){cout<<s->cap<<" ";for(U m:s->m)cout<<hex<<m<<" ";cout<<dec<<endl;}}}
    }
   }
  }
 }
 cout<<"eligible "<<eligible<<" tests "<<tests<<" conservative failures "<<bad<<" refinements "<<refinements<<" full failures "<<fail<<endl;return fail?1:0;
}
