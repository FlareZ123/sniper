#include <array>
#include <vector>
#include <map>
#include <set>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <cstdint>
using namespace std;
using V=array<int,2>; using M=array<int,4>;
int A[27][27],B[27][27],N[27],I[27],F[3][27],sq[27];
int add(int a,int b){return A[a][b];} int mul(int a,int b){return B[a][b];} int sub(int a,int b){return A[a][N[b]];}
int powh(int a,int n){int v=1;for(;n;n>>=1,a=mul(a,a))if(n&1)v=mul(v,a);return v;}
void init(){for(int a=0;a<27;a++)for(int b=0;b<27;b++){int v=0,p=1;for(int j=0;j<3;j++,p*=3)v+=p*((a/p+b/p)%3);A[a][b]=v;int t[5]={};for(int i=0,pi=1;i<3;i++,pi*=3)for(int j=0,pj=1;j<3;j++,pj*=3)t[i+j]+=(a/pi%3)*(b/pj%3);for(int i=4;i>=3;i--){t[i-2]+=t[i];t[i-3]+=2*t[i];}B[a][b]=t[0]%3+3*(t[1]%3)+9*(t[2]%3);}
for(int a=0;a<27;a++){N[a]=mul(2,a);I[a]=a?powh(a,25):0;sq[a]=a&&powh(a,13)==1;for(int j=0,e=1;j<3;j++,e*=3)F[j][a]=powh(a,e);}for(int a=1;a<27;a++)assert(mul(a,I[a])==1);}
M mm(M a,M b){return {add(mul(a[0],b[0]),mul(a[1],b[2])),add(mul(a[0],b[1]),mul(a[1],b[3])),add(mul(a[2],b[0]),mul(a[3],b[2])),add(mul(a[2],b[1]),mul(a[3],b[3]))};}
int det(M a){return sub(mul(a[0],a[3]),mul(a[1],a[2]));} M inv(M a){int d=I[det(a)];assert(d);return {mul(d,a[3]),mul(d,N[a[1]]),mul(d,N[a[2]]),mul(d,a[0])};}
M tr(M a){return {a[0],a[2],a[1],a[3]};} M frob(M a,int j){for(int&x:a)x=F[j][x];return a;}
M mplus(M a,M b){for(int i=0;i<4;i++)a[i]=add(a[i],b[i]);return a;}
V mv(M a,V x){return {add(mul(a[0],x[0]),mul(a[1],x[1])),add(mul(a[2],x[0]),mul(a[3],x[1]))};}
V apply(M a,int j,V x){for(int&v:x)v=F[j][v];return mv(a,x);}
int vd(V a,V b){return sub(mul(a[0],b[1]),mul(a[1],b[0]));}
V scale(int a,V x){return {mul(a,x[0]),mul(a,x[1])};} V vs(V a,V b){return {sub(a[0],b[0]),sub(a[1],b[1])};}
const int SIZE=27*27*27*27;
int enc(M a){return ((a[3]*27+a[2])*27+a[1])*27+a[0];} M dec(int x){M a;for(int&v:a){v=x%27;x/=27;}return a;}
int encv(V a){return a[0]+27*a[1];} V decv(int a){return {a%27,a/27};}
// Returns -1 if L preserves an H-line, else the exact sign mask of det(z,Lz).
int mask(M a,int j){int m=0;for(int t=0;t<28;t++){V z=t==27?V{0,1}:V{1,t};int v=vd(z,apply(a,j,z));if(!v)return -1;if(sq[v])m|=1<<t;}return m;}
vector<int> valid[3],reps[3]; vector<int> masks[3]; map<int,vector<int>> bymask[3];
void classify(){int g=2;while(powh(g,13)==1||powh(g,2)==1)g++;assert(powh(g,26)==1&&powh(g,13)!=1&&powh(g,2)!=1);vector<M> gen={{0,1,1,0},{1,1,0,1},{1,3,0,1},{1,9,0,1},{g,0,0,1}};for(int j=0;j<3;j++){masks[j].assign(SIZE,-1);for(int i=0;i<SIZE;i++){M a=dec(i);if(j==0&&add(a[0],a[3]))continue;int m=mask(a,j);if(m>=0){masks[j][i]=m;valid[j].push_back(i);bymask[j][m].push_back(i);}}
 vector<char>seen(SIZE);vector<M> right;for(M T:gen)right.push_back(frob(inv(T),j));for(int i:valid[j])if(!seen[i]){reps[j].push_back(i);vector<int>q={i};seen[i]=1;for(size_t k=0;k<q.size();k++){M a=dec(q[k]);for(size_t s=0;s<gen.size();s++){int b=enc(mm(mm(gen[s],a),right[s]));assert(masks[j][b]>=0);if(!seen[b]){seen[b]=1;q.push_back(b);}}}}
 cout<<"j="<<j<<" valid="<<valid[j].size()<<" masks="<<bymask[j].size()<<" conjugacy_reps="<<reps[j].size()<<endl;}}
vector<int> label(SIZE,-1); vector<M> cosrep;
void graphgroup(){int a=3,b=9;vector<V>S;for(int x=0;x<3;x++)for(int y=0;y<3;y++)for(int z=0;z<3;z++)S.push_back({add(x,mul(z,a)),add(y,mul(z,b))});
 // Normalize k=(-x2,x1) and the bottom covector space by the same P.
 int f2=-1;for(int x=0;x<27;x++)if(add(N[F[1][b]],mul(F[1][x],F[1][a]))==add(N[b],mul(F[1][x],a)))f2=x;assert(f2>=0);M P={1,f2,1,F[1][f2]};M Pi=inv(P),R=tr(Pi);set<int>check;for(V x:S){V k=mv(P,{N[x[1]],x[0]});assert(k[1]==F[1][k[0]]);check.insert(k[0]);}assert(check.size()==27);
 vector<M>G;set<int>gs;for(V x:S)for(V y:S)for(V z:S){V r=vs(y,scale(a,x)),s=vs(z,scale(b,x));M t=mm(mm(R,{r[0],r[1],s[0],s[1]}),Pi);G.push_back(t);assert(gs.insert(enc(t)).second);}assert(G.size()==19683);
 for(int col=0;col<2;col++){set<int>p;for(M t:G)p.insert(t[col]+27*t[col+2]);assert(p.size()==729);}for(int row=0;row<2;row++){set<int>p;for(M t:G)p.insert(t[2*row]+27*t[2*row+1]);assert(p.size()==729);}
 for(int i=0;i<SIZE;i++)if(label[i]<0){int k=cosrep.size();M t=dec(i);cosrep.push_back(t);for(M g:G){int u=enc(mplus(t,g));assert(label[u]<0);label[u]=k;}}assert(cosrep.size()==27);cout<<"P=";for(int v:P)cout<<v<<",";cout<<" graph_group="<<G.size()<<" cosets="<<cosrep.size()<<endl;}
// For an H-independent u,v, the unique scalar offsets making the two rows vanish.
// Directly test the residual graph using the quotient label; no matrix-rank heuristic.
uint32_t excluded(M L,int j,M M0,int k,bool anti,uint64_t &trials){vector<V>lv(729),mv0(729);for(int a=1;a<729;a++){V u=decv(a);lv[a]=apply(L,j,u);mv0[a]=apply(M0,k,u);}uint32_t found=0;for(int a=1;a<729;a++){V u=decv(a);for(int b=1;b<729;b++){V v=decv(b);int d=vd(u,v);if(!d)continue;int e=I[d];V r=lv[anti?b:a],s=mv0[anti?a:b];M off={N[mul(vd(r,v),e)],N[mul(vd(u,r),e)],N[mul(vd(s,v),e)],N[mul(vd(u,s),e)]};assert(mv(off,{u[0],v[0]})==V({N[r[0]],N[s[0]]}));assert(mv(off,{u[1],v[1]})==V({N[r[1]],N[s[1]]}));found|=1u<<label[enc(off)];trials++;if(found==(1u<<27)-1)return found;}}return found;}
int main(){init();graphgroup();classify();uint64_t total=0,wins=0,trials=0;for(int j=0;j<3;j++)for(int k=0;k<3;k++){uint64_t n=0,w=0,t=0;for(int a:reps[j]){int m=masks[j][a];auto it=bymask[k].find(m);if(it==bymask[k].end())continue;for(int b:it->second){n++;for(int anti=0;anti<2;anti++){uint32_t f=excluded(dec(a),j,dec(b),k,anti,t);if(f!=(1u<<27)-1){w++;cout<<"SURVIVOR j="<<j<<" k="<<k<<" L="<<a<<" M="<<b<<" anti="<<anti<<" mask="<<f<<endl;}}}}cout<<"j,k="<<j<<","<<k<<" pairs="<<n<<" orientations="<<2*n<<" survivors="<<w<<" independent_trials="<<t<<endl;total+=n;wins+=w;trials+=t;}cout<<"TOTAL pairs="<<total<<" orientations="<<2*total<<" survivors="<<wins<<" trials="<<trials<<endl;}
