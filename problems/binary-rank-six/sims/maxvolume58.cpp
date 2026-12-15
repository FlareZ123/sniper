// Independent rank-six binary rectangle partition census.
// C++20. No input from either previous enumerator; only literal certificate catalog.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr int N=6;
using Basis=array<int,N>;
using Mat=vector<U>;
U bit(int i){return U(1)<<i;}
int pc(U x){return popcount(x);}
int take(U& x){int i=countr_zero(x);x&=x-1;return i;}
U mask(int n){return n==64?~U(0):bit(n)-1;}
struct Pair { U r=0,c=0; };
Pair operator&(Pair a,Pair b){return {a.r&b.r,a.c&b.c};}
Pair operator|(Pair a,Pair b){return {a.r|b.r,a.c|b.c};}
Pair operator-(Pair a,Pair b){return {a.r&~b.r,a.c&~b.c};}
bool empty(Pair a){return !(a.r|a.c);}
int size(Pair a){return pc(a.r)+pc(a.c);}
int pop(Pair& a){return a.r?take(a.r):64+take(a.c);}
Pair singleton(int v){return v<64?Pair{bit(v),0}:Pair{0,bit(v-64)};}
long long choose[64][7];
vector<unsigned> orbit;
vector<Basis> bases;
vector<array<int,64>> perms;
unsigned indexof(Basis b){sort(b.begin(),b.end());unsigned n=0;for(int i=0;i<6;i++)n+=choose[b[i]-1][i+1];return n;}
unsigned id(Basis b){return orbit[indexof(b)];}
Basis transpose_basis(Basis b){Basis t{};for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(b[i]&1<<j)t[j]|=1<<i;return t;}
void prepare(){
 for(int n=0;n<64;n++){choose[n][0]=1;for(int k=1;k<=6;k++)choose[n][k]=(n?choose[n-1][k-1]+choose[n-1][k]:0);}
 Basis p{0,1,2,3,4,5};do{array<int,64> q{};for(int x=1;x<64;x++)for(int j=0;j<6;j++)if(x&1<<j)q[x]|=1<<p[j];perms.push_back(q);}while(next_permutation(p.begin(),p.end()));
 orbit.resize(choose[63][6]);
 for(int a=1;a<=58;a++)for(int b=a+1;b<=59;b++)for(int c=b+1;c<=60;c++)for(int d=c+1;d<=61;d++)for(int e=d+1;e<=62;e++)for(int f=e+1;f<=63;f++){
  Basis v{a,b,c,d,e,f};if(id(v))continue;
  bases.push_back(v);unsigned k=bases.size();
  for(const auto& p:perms){Basis w;for(int j=0;j<6;j++)w[j]=p[v[j]];auto& slot=orbit[indexof(w)];assert(!slot||slot==k);slot=k;}
 }
 assert(all_of(orbit.begin(),orbit.end(),[](auto n){return n>0;}));
 cerr<<"ORBITS "<<orbit.size()<<" "<<bases.size()<<"\n";
}
// Bareiss elimination, exact signed integer determinant, including zero pivots.
int det(array<array<int,6>,6> a,int n){
 int prev=1,sgn=1;for(int k=0;k<n-1;k++){
  int t=k;while(t<n&&!a[t][k])t++;if(t==n)return 0;
  if(t!=k){swap(a[t],a[k]);sgn=-sgn;}
  int p=a[k][k];for(int i=k+1;i<n;i++)for(int j=k+1;j<n;j++){int z=p*a[i][j]-a[i][k]*a[k][j];assert(z%prev==0);a[i][j]=z/prev;}
  for(int i=k+1;i<n;i++)a[i][k]=0;
  prev=p;
 }
 return sgn*a[n-1][n-1];
}
struct Catalog{Mat a,b;vector<int> rd,cd;};
Mat transpose(const Mat&a,int m){Mat b(m);for(int i=0;i<(int)a.size();i++)for(U s=a[i];s;){int j=take(s);assert(j<m);b[j]|=bit(i);}return b;}
vector<int> degrees(const Mat&a){vector<int>d;for(U x:a)d.push_back(pc(x));sort(d.begin(),d.end());return d;}
vector<Catalog> catalog;
void insertcat(Mat a,int m){Mat b=transpose(a,m);catalog.push_back({a,b,degrees(a),degrees(b)});}
void load(const char* filename){
 ifstream in(filename);assert(in);int ncat;in>>ncat;assert(ncat>0);
 for(int k=0;k<ncat;k++){int n,m,t;in>>n>>m>>t;assert(n>0&&n<64&&m>0&&m<64&&t<=12);Mat a(n);for(U& x:a){in>>hex>>x>>dec;assert(x&&!(x&~mask(m)));}Mat left=a;
  for(int l=0;l<t;l++){U r,c;in>>hex>>r>>c>>dec;assert(r&&c&&!(r&~mask(n))&&!(c&~mask(m)));while(r){int i=take(r);assert((left[i]&c)==c);left[i]^=c;}}
  assert(all_of(left.begin(),left.end(),[](U x){return !x;}));insertcat(a,m);insertcat(transpose(a,m),n);
 }
 string extra;assert(!(in>>extra));cerr<<"CHECKED_CATALOG "<<ncat<<"\n";
}
// Exact simultaneous column refinement after each chosen row image.
struct Iso{
 const Mat &a,&b,&ac,&bc;int n,m;vector<int> maprow;U used=0,done=0;
 vector<int> da,db;
 Iso(const Mat&A,const Mat&B,const Mat&AC,const Mat&BC):a(A),b(B),ac(AC),bc(BC),n(a.size()),m(ac.size()),maprow(n,-1){assert(n<32);for(U x:a)da.push_back(pc(x));for(U x:b)db.push_back(pc(x));}
 bool refine(){
  vector<U> x(m),y(m);for(int j=0;j<m;j++){x[j]=U(pc(ac[j]))<<32;y[j]=U(pc(bc[j]))<<32;}
  for(U todo=done;todo;){int i=take(todo);for(int j=0;j<m;j++){if(a[i]&bit(j))x[j]|=bit(i);if(b[maprow[i]]&bit(j))y[j]|=bit(i);}}
  sort(x.begin(),x.end());sort(y.begin(),y.end());return x==y;
 }
 U options(int i){U v=0;for(int j=0;j<n;j++)if(!(used&bit(j))&&da[i]==db[j]){
  bool ok=true;for(U q=done;q;){int k=take(q);if(pc(a[i]&a[k])!=pc(b[j]&b[maprow[k]])){ok=false;break;}}
  if(ok)v|=bit(j);
 }return v;}
 bool dfs(){if(pc(done)==n)return refine();int i=-1;U opts=0;for(U q=mask(n)&~done;q;){int k=take(q);U v=options(k);if(i<0||pc(v)<pc(opts)){i=k;opts=v;if(!opts)return false;}}
  for(;opts;){int j=take(opts);maprow[i]=j;done|=bit(i);used|=bit(j);if(refine()&&dfs())return true;done^=bit(i);used^=bit(j);maprow[i]=-1;}
  return false;
 }
};
int certify(const Mat&a,int m){Mat ac=transpose(a,m);auto rd=degrees(a),cd=degrees(ac);for(int k=0;k<(int)catalog.size();k++){auto& b=catalog[k];if(rd!=b.rd||cd!=b.cd)continue;if(Iso(a,b.a,ac,b.b).dfs())return k;}return -1;}
U atoms(U fam){bool can[64]{};can[0]=true;U a=0;
 for(int x=1;x<64;x++){bool decomp=false;for(int y=(x-1)&x;y;y=(y-1)&x)if((fam&bit(y))&&can[x^y]){decomp=true;break;}
  bool present=fam&bit(x);can[x]=present||decomp;if(present&&!decomp)a|=bit(x);
 }return a;}
long long nonsingular=0,orient=0,eligible=0,visits=0,leaves=0,exceptions=0,largest=0;
array<long long,15> detcount{},eligiblecount{},leafcount{},maxmin_by_det{};
array<U,15> witnessR{},witnessC{};
array<unsigned,15> witnessBasis{};
vector<long long> hits;
struct Search{
 Basis b,t;unsigned k;int d=0;int xnum[64][6]{},ynum[64][6]{};U R0=0,C0=0;Pair adj[128]{};
 bool earlier(Basis v){return id(v)<k||id(transpose_basis(v))<k;}
 Search(Basis B,unsigned K):b(B),t(transpose_basis(B)),k(K){}
 bool init(){
  array<array<int,6>,6>a{},z{};for(int i=0;i<6;i++)for(int j=0;j<6;j++)a[i][j]=(b[i]>>j)&1;
  int sd=det(a,6);if(!sd)return false;nonsingular++;d=abs(sd);assert(d<=14);detcount[d]++;
  if(id(t)<k)return false;
  orient++;
  int adjugate[6][6]{};for(int i=0;i<6;i++)for(int j=0;j<6;j++){
   int ii=0;for(int r=0;r<6;r++)if(r!=j){int jj=0;for(int c=0;c<6;c++)if(c!=i)z[ii][jj++]=a[r][c];ii++;}
   adjugate[i][j]=((i+j)%2?-1:1)*(sd<0?-1:1)*det(z,5);
  }
  for(int i=0;i<6;i++)for(int j=0;j<6;j++){int s=0;for(int l=0;l<6;l++)s+=a[i][l]*adjugate[l][j];assert(s==(i==j?d:0));}
  for(int i=0;i<6;i++){R0|=bit(b[i]);C0|=bit(t[i]);}
  U R=0,C=0;
  for(int x=1;x<64;x++){
   bool okr=true,okc=true;for(int i=0;i<6;i++)for(int j=0;j<6;j++)if(x&1<<j){xnum[x][i]+=adjugate[j][i];ynum[x][i]+=adjugate[i][j];}
   for(int i=0;i<6;i++){
    if(abs(xnum[x][i])>d)okr=false;
    if(abs(ynum[x][i])>d)okc=false;
    if(okr&&abs(xnum[x][i])==d){Basis q=b;q[i]=x;if(earlier(q))okr=false;}
    if(okc&&abs(ynum[x][i])==d){Basis q=t;q[i]=x;if(earlier(transpose_basis(q)))okc=false;}
   }
   if(okr)R|=bit(x);
   if(okc)C|=bit(x);
  }
  assert((R&R0)==R0&&(C&C0)==C0);
  R&=~R0;C&=~C0;if(pc(R)<7||pc(C)<7)return false;
  // Two simultaneous replacements: determinant ratio equals a 2x2 minor.
  for(U q=R;q;){int x=take(q);for(U p=q;p;){int y=take(p);bool ok=true;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)if(abs(xnum[x][i]*xnum[y][j]-xnum[x][j]*xnum[y][i])>d*d)ok=false;
    if(ok){adj[x].r|=bit(y);adj[y].r|=bit(x);}}}
  for(U q=C;q;){int x=take(q);for(U p=q;p;){int y=take(p);bool ok=true;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)if(abs(ynum[x][i]*ynum[y][j]-ynum[x][j]*ynum[y][i])>d*d)ok=false;
    if(ok){adj[x+64].c|=bit(y);adj[y+64].c|=bit(x);}}}
  for(U q=R;q;){int x=take(q);for(U p=C;p;){int y=take(p);int s=value(x,y);if(s==0||s==d){adj[x].c|=bit(y);adj[y+64].r|=bit(x);}}}
  Pair P{R,C};bool changed=true;while(changed){changed=false;Pair drop{};for(Pair q=P;!empty(q);){int v=pop(q);Pair a=adj[v]&P;if(pc(a.r)<(v<64?6:7)||pc(a.c)<(v<64?7:6))drop=drop|singleton(v);}changed=!empty(drop);P=P-drop;}
  if(pc(P.r)<7||pc(P.c)<7)return false;
  eligible++;eligiblecount[d]++;dfs({},P,{});return true;
 }
 int value(int x,int y){int s=0;for(int i=0;i<6;i++)if(y&1<<i)s+=xnum[x][i];return s;}
 void check(Pair chosen){
  if(pc(chosen.r)<7||pc(chosen.c)<7)return;
  leaves++;leafcount[d]++;U R=chosen.r|R0,C=chosen.c|C0;int mmin=min(pc(R),pc(C));largest=max(largest,(long long)mmin);
  if(mmin>maxmin_by_det[d]){maxmin_by_det[d]=mmin;witnessR[d]=R;witnessC[d]=C;witnessBasis[d]=k;}
  if(pc(atoms(R))<=12||pc(atoms(C))<=12)return;
  // Complete the compatible pair in the unrestricted cube, regardless of
  // volume pruning. The original matrix is a submatrix of this completion.
  U fullC=0, fullR=0;
  for(int y=1;y<64;y++){bool ok=true;for(U q=R;q;){int s=value(take(q),y);if(s!=0&&s!=d){ok=false;break;}}if(ok)fullC|=bit(y);}
  for(int x=1;x<64;x++){bool ok=true;for(U q=fullC;q;){int s=value(x,take(q));if(s!=0&&s!=d){ok=false;break;}}if(ok)fullR|=bit(x);}
  assert((fullR&R)==R&&(fullC&C)==C);
  R=fullR;C=fullC;
  U ar=atoms(R),ac=atoms(C);if(pc(ar)<=12||pc(ac)<=12)return;
  Mat a;for(U q=ar;q;){int x=take(q);U row=0;int j=0;for(U p=ac;p;j++){int y=take(p);int s=value(x,y);assert(s==0||s==d);if(s==d)row|=bit(j);}a.push_back(row);}
  int h=certify(a,pc(ac));if(h<0){cerr<<"UNCERTIFIED basis "<<k<<" d "<<d<<" R "<<hex<<R<<" C "<<C<<dec<<" rows "<<a.size()<<" cols "<<pc(ac)<<"\n";for(U x:a)cerr<<hex<<x<<" ";cerr<<dec<<"\n";exit(2);}hits[h]++;exceptions++;
 }
 // Pivoted Bron-Kerbosch, only branches with adequate two-side capacity.
 void dfs(Pair chosen,Pair P,Pair X){visits++;
  if(pc(chosen.r|P.r)<7||pc(chosen.c|P.c)<7)return;
  if(empty(P)){if(empty(X))check(chosen);return;}
  int pivot=-1,best=-1;for(Pair q=P|X;!empty(q);){int v=pop(q);int w=size(P&adj[v]);if(w>best){best=w;pivot=v;}}
  Pair Q=P-adj[pivot];while(!empty(Q)){int v=pop(Q);Pair s=singleton(v);dfs(chosen|s,P&adj[v],X&adj[v]);P=P-s;X=X|s;}
 }
};
int main(int argc,char**argv){if(argc!=2){cerr<<"usage: maxvolume58 witnesses.txt\n";return 1;}load(argv[1]);hits.resize(catalog.size());prepare();
 for(unsigned k=1;k<=bases.size();k++){Search(bases[k-1],k).init();if(k%10000==0)cerr<<"progress "<<k<<" eligible "<<eligible<<" visits "<<visits<<" leaves "<<leaves<<" exceptions "<<exceptions<<"\n";}
 cout<<"DONE bases "<<bases.size()<<" nonsingular "<<nonsingular<<" oriented "<<orient<<" eligible "<<eligible<<" visits "<<visits<<" leaves "<<leaves<<" exceptions "<<exceptions<<" largest_min "<<largest<<"\n";
 for(int d=1;d<=14;d++)if(detcount[d])cout<<"DET "<<d<<" "<<detcount[d]<<" "<<eligiblecount[d]<<" "<<leafcount[d]<<" maxmin "<<maxmin_by_det[d]<<" witness "<<witnessBasis[d]<<" "<<hex<<witnessR[d]<<" "<<witnessC[d]<<dec<<"\n";
 for(int k=0;k<(int)hits.size();k+=2)cout<<"CATALOG "<<k/2+1<<" "<<hits[k]+hits[k+1]<<"\n";
}
