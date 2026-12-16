// A64 independent complementary-pencil census with a local tensor obstruction.
// This implementation uses only first-column additions in its main enumeration;
// it does not prune prefixes by the simultaneous centralizer.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Bits=uint64_t;
using Mat=array<int,6>;
const Mat Id={1,2,4,8,16,32};
int action(const Mat &a,int z){int r=0;while(z){int i=__builtin_ctz(z);z&=z-1;r^=a[i];}return r;}
Mat mxor(Mat a,const Mat& b){for(int i=0;i<6;i++)a[i]^=b[i];return a;}
Mat mul(const Mat &a,const Mat &b){Mat r;for(int i=0;i<6;i++)r[i]=action(a,b[i]);return r;}
int rank6(const Mat &a){int p[6]={},n=0;for(int v:a){while(v){int i=__builtin_ctz(v);if(p[i])v^=p[i];else{p[i]=v;n++;break;}}}return n;}
Mat inverse(const Mat &a){Mat b{};for(int z=1;z<64;z++){int y=action(a,z);if(y && !(y&(y-1)))b[__builtin_ctz(y)]=z;}assert(mul(a,b)==Id && mul(b,a)==Id);return b;}
Bits packed(const Mat &a){Bits r=0;for(int i=0;i<6;i++)r|=Bits(a[i])<<(6*i);return r;}
int degree(int f){return f?31-__builtin_clz(f):-1;}
int rem(int f,int p){while(f && degree(f)>=degree(p))f^=p<<(degree(f)-degree(p));return f;}
int pmul(int f,int g){int h=0;for(;g;g>>=1,f<<=1)if(g&1)h^=f;return h;}
vector<int> irreducible(int d){vector<int> ps;for(int f=(1<<d)+1;f<(2<<d);f+=2){bool ok=true;for(int g=2;g<(1<<(d/2+1));g++)if(rem(f,g)==0){ok=false;break;}if(ok)ps.push_back(f);}return ps;}
Mat eval(int f,const Mat& a){Mat r{};for(int i=degree(f);i>=0;i--){r=mul(r,a);if((f>>i)&1)r=mxor(r,Id);}return r;}
Mat blockmat(const vector<int>& polys){Mat a{};int j=0;for(int p:polys){int d=degree(p);for(int i=0;i<d-1;i++)a[j+i]=1<<(j+i+1);a[j+d-1]=(p^(1<<d))<<j;j+=d;}assert(j==6);return a;}
vector<vector<int>> types(){vector<vector<int>> t;auto p3=irreducible(3);for(int p:irreducible(6))t.push_back({p});for(int p:irreducible(4))t.push_back({pmul(7,p)});t.push_back({pmul(p3[0],p3[1])});for(int p:p3){t.push_back({pmul(p,p)});t.push_back({p,p});}t.push_back({pmul(7,pmul(7,7))});t.push_back({pmul(7,7),7});t.push_back({7,7,7});assert(t.size()==20);return t;}
// Check the Möbius quotient independently via the characteristic elementary divisors.
vector<int> signature(const Mat& a){vector<int> v;for(int d=2;d<=6;d++)for(int p:irreducible(d)){Mat f=eval(p,a),g=f;for(int k=1;k<=6/d;k++){v.push_back(rank6(g));g=mul(f,g);}}return v;}
vector<int> representatives(const vector<vector<int>>& ts){vector<vector<int>> sig;for(auto t:ts)sig.push_back(signature(blockmat(t)));set<vector<int>> visited;vector<int> reps;for(int i=0;i<(int)ts.size();i++){if(visited.count(sig[i]))continue;reps.push_back(i);Mat a=blockmat(ts[i]),ap=mxor(a,Id),ai=inverse(a),api=inverse(ap);for(auto b:{a,ap,ai,api,mul(a,api),mul(ap,ai)}){auto s=signature(b);assert(find(sig.begin(),sig.end(),s)!=sig.end());visited.insert(s);}}assert(visited.size()==20);return reps;}
// All seven nonzero vectors of the abstract Fano plane may label the seven
// occurrences in a star. Keep one bijection per labeled incidence structure.
vector<array<int,7>> labels;
array<uint32_t,128> fano{};
void init_fano(){array<int,7> p={1,2,3,4,5,6,7};set<vector<int>> seen;do{vector<int> lines;for(int i=0;i<7;i++)for(int j=i+1;j<7;j++)for(int k=j+1;k<7;k++)if((p[i]^p[j]^p[k])==0)lines.push_back((1<<i)|(1<<j)|(1<<k));assert(lines.size()==7);if(seen.insert(lines).second){int n=labels.size();labels.push_back(p);for(int l:lines)fano[l]|=uint32_t(1)<<n;}}while(next_permutation(p.begin(),p.end()));assert(labels.size()==30);}
// Build the actual seven support masks for a star; bit zero is omitted.
static Bits planes[64][64][64];
void init_planes(){for(int x=1;x<64;x++)for(int y=1;y<64;y++)if(x!=y)for(int z=1;z<64;z++)if(z!=x&&z!=y&&z!=(x^y)){Bits m=0;for(int c:{x,y,z,x^y,x^z,y^z,x^y^z})m|=Bits(1)<<c;planes[x][y][z]=m;}}
int reduce15(int v,const array<int,15>& piv){while(v){int j=__builtin_ctz(v);if(!piv[j])break;v^=piv[j];}return v;}
int add15(int v,array<int,15>&piv){v=reduce15(v,piv);if(!v)return 0;piv[__builtin_ctz(v)]=v;return 1;}
int tensor(int label,int y){int r=0;for(int j=0;j<3;j++)if(label>>j&1)r|=y<<(5*j);return r;}
int quotient(int y,int x){int k=__builtin_ctz(x);if(y>>k&1)y^=x;return (y&((1<<k)-1))|((y>>(k+1))<<k);}
// Existence of W implies a bilinear map on K_x x V/<x>, with 3 independent
// output forms. Each prescribed incidence tensor is in its common kernel.
// Test both dimension and saturation of that tensor span for every labeling.
bool tensor_star(int x,const array<Bits,7>& masks,uint32_t candidates){
 array<uint32_t,7> qs{};for(int i=0;i<7;i++){Bits b=masks[i];while(b){int y=__builtin_ctzll(b);b&=b-1;qs[i]|=uint32_t(1)<<quotient(y,x);}assert(__builtin_popcount(qs[i])==4);}
 while(candidates){int k=__builtin_ctz(candidates);candidates&=candidates-1;auto p=labels[k];array<int,15> piv{};int n=0;for(int i=0;i<7;i++){uint32_t b=qs[i]&~uint32_t(1);while(b){int y=__builtin_ctz(b);b&=b-1;n+=add15(tensor(p[i],y),piv);}}
  if(n>12)continue;bool ok=true;for(int i=0;i<7&&ok;i++)for(int y=1;y<32;y++)if(!(qs[i]>>y&1)&&!reduce15(tensor(p[i],y),piv)){ok=false;break;}if(ok)return true;
 }return false;
}
struct Search{
 Mat A;vector<int> pol;int typ;array<int,64> av{},bv{};array<array<int,64>,4> off{},ainv{};
 array<array<Bits,64>,64> avoid{};array<array<int,64>,4> ib{};
 uint64_t raw=0,firstcount=0,firstfano=0,firsttensor=0,starall=0,fanoall=0,tensorall=0;
 ofstream allstar,alltensor;
 Search(int ty,vector<int> p,string pref):A(blockmat(p)),pol(p),typ(ty),allstar(pref+".star"),alltensor(pref+".tensor"){
  for(int z=0;z<64;z++){av[z]=action(A,z);off[0][z]=0;off[1][z]=z;off[2][z]=av[z];off[3][z]=z^av[z];for(int c=0;c<64;c++){Bits m=0;for(int r=0;r<4;r++)m|=Bits(1)<<(c^off[r][z]);avoid[z][c]=m;}}
  for(int r=1;r<4;r++)for(int z=0;z<64;z++)ainv[r][off[r][z]]=z;
 }
 inline int bval(int z,int c)const{return bv[z&31]^((z&32)?c:0);}
 inline array<Bits,7> star(int x,int c)const{
  array<Bits,7> m;for(int r=1;r<4;r++){int z=ainv[r][x];m[r-1]=planes[z][av[z]][bval(z,c)];}
  for(int r=0;r<4;r++){int z=ib[r][x];if(z<0){z=ib[r][x^c^off[r][32]];assert(z>=0);z^=32;}m[3+r]=planes[z][av[z]][bval(z,c)];}return m;
 }
 inline bool counts(const array<Bits,7>& m,Bits &triples)const{
  Bits s0=0,s1=0,s2=0;for(Bits v:m){s2^=(s0&s1&v);s1^=(s0&v);s0^=v;}if((s1&~s0)||(s2&~s1))return false;triples=s0&s1&~s2;return true;
 }
 uint32_t fanos(const array<Bits,7>& m,Bits triples,int x)const{
  uint32_t f=(uint32_t(1)<<30)-1;int pivot=__builtin_ctz(x);while(triples){int y=__builtin_ctzll(triples);triples&=triples-1;if(y>>pivot&1)continue;int t=0;for(int i=0;i<7;i++)if(m[i]>>y&1)t|=1<<i;f&=fano[t];if(!f)break;}return f;
 }
 void last(Bits mask){if(!mask)return;for(int r=0;r<4;r++){ib[r].fill(-1);for(int z=0;z<32;z++){int y=bv[z]^off[r][z];assert(ib[r][y]<0);ib[r][y]=z;}}
  raw+=__builtin_popcountll(mask);while(mask){int c=__builtin_ctzll(mask);mask&=mask-1;auto m=star(1,c);Bits tri;if(!counts(m,tri))continue;firstcount++;
   // Independently enumerate the weaker pair-count survivors first; the
   // new Fano/tensor test is then applied on every star of each survivor.
   bool ok=true;for(int x=2;x<64;x++){auto n=star(x,c);Bits tr;if(!counts(n,tr)){ok=false;break;}}
   if(!ok)continue;starall++;bool fo=true,to=true;for(int x=1;x<64;x++){auto n=star(x,c);Bits tr;assert(counts(n,tr));uint32_t ff=fanos(n,tr,x);if(!ff){fo=to=false;break;}if(to&&!tensor_star(x,n,ff))to=false;}Mat B;for(int i=0;i<5;i++)B[i]=bv[1<<i];B[5]=c;allstar<<packed(A)<<' '<<packed(B)<<'\n';if(fo)fanoall++;if(to){tensorall++;alltensor<<packed(A)<<' '<<packed(B)<<'\n';}
  }
 }
 void dfs(int d){int n=1<<d;Bits cand=~Bits(0);for(int z=0;z<n;z++)cand&=~avoid[z+n][bv[z]];if(d==5){last(cand);return;}
  while(cand){int c=__builtin_ctzll(cand);cand&=cand-1;if(d==0){bool ok=true;for(int r=1;r<4;r++)if((c^off[r][1])<c)ok=false;if(!ok)continue;}for(int z=0;z<n;z++)bv[z+n]=bv[z]^c;dfs(d+1);}
 }
 void run(){dfs(0);allstar.flush();alltensor.flush();cout<<"type "<<typ<<" raw "<<raw<<" first "<<firstcount<<" allstar "<<starall<<" allfano "<<fanoall<<" alltensor "<<tensorall<<endl;}
};
int main(int argc,char** argv){auto ts=types();auto reps=representatives(ts);if(argc==1){for(int i=0;i<(int)ts.size();i++){cout<<i<<" :";for(int p:ts[i])cout<<' '<<p;cout<<" rep="<<(find(reps.begin(),reps.end(),i)!=reps.end())<<endl;}return 0;}int i=stoi(argv[1]);assert(i>=0&&i<20&&argc==3);init_planes();init_fano();Search s(i,ts[i],argv[2]);s.run();return 0;}
