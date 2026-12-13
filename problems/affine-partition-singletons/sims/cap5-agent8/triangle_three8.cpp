// Agent 8. Three-selected-vertex triangle: exhaustive geometric relaxation.
// Inherits A10's full repeated-residue orbit screen (not its two-vertex search).
#include "../cap5-agent122/profile_screen122.hpp"
using Key=array<int,5>;
// Invariant under M -> scalar * affine(M,lambda,d), scalar,lambda !=0.
Key multi_key(M5 M) {
 assert(M[0]==0);
 int j=1;while(j<=4&&!M[j])++j;
 if(j==5)return {};
 Key best;best.fill(17);
 for(int l=1;l<17;l++){
  auto a=affine(M,l,0);int b=iv[a[j]];
  for(int &x:a)x=m(x*b);
  if(j<4)a=affine(a,1,m(-a[j+1]*iv[j+1]));
  best=min(best,a);
 }
 return best;
}
void strengthen_multi_types(){
 map<E,int> idx;for(int i=0;i<(int)cats.size();i++)idx[cats[i].e]=i;
 vector<int> used(cats.size());map<Key,int> ids;
 for(int c=8;c<=10;c++){
  ifstream f("graphs"+to_string(c)+".txt");assert(f);string line;
  while(getline(f,line)){
   istringstream s(line);E e{};for(auto &x:e){int j;s>>j;x=j;}
   vector<int> z(18-c);for(auto &x:z)s>>x;assert(s);
   int i=idx.at(e),a=used[i]++;assert(a<(int)cats[i].types.size());
   Raw R=interpolate(e,z);
   for(int d=0;d<18;d++)if(e[d]>1){
    V2 v=d==17?V2{0,1}:V2{1,d};auto M=eval(R,13-c,v);
    int j=1;while(j<=4&&!M[j])++j;
    assert(cats[i].types[a][d]==5000+j);
    Key k=multi_key(M);
    auto it=ids.find(k);
    if(it==ids.end())it=ids.emplace(k,5000+ids.size()).first;
    assert(it->second<65536);
    cats[i].types[a][d]=it->second;
   }
  }
 }
 for(int i=0;i<(int)cats.size();i++)assert(used[i]==(int)cats[i].types.size());
 cerr<<"multi_orbits="<<ids.size()<<"\n";
}
vector<Mask> sets(int k){vector<Mask> a;for(Mask s=0;s<(1u<<16);s++)if(__builtin_popcount(s)==k)a.push_back(s);return a;}

using Triple=array<int,3>;
vector<Triple> permutations3(){vector<Triple>p;Triple a{0,1,2};do{p.push_back(a);}while(next_permutation(a.begin(),a.end()));return p;}
P perm(P p,Triple a){return {p[a[0]],p[a[1]],p[a[2]]};}
vector<P> offorbits(){set<P>seen;vector<P>reps;auto ps=permutations3();
 for(int a=1;a<17;a++)for(int b=1;b<17;b++){P z{1,a,b};if(z==P{1,1,1}||seen.count(z))continue;
  set<P>o;for(auto q:ps){P x=perm(z,q);o.insert(norm(x));for(auto&v:x)v=iv[v];o.insert(norm(x));}
  assert(*o.begin()==z);seen.insert(o.begin(),o.end());reps.push_back(z);}
 assert(seen.size()==255&&reps.size()==29);return reps;}
struct Sym{array<int,3>dst;array<array<Mask,560>,3>map;};
// Stabilizer of the marked triangle and unordered off-pair. Normalize after
// permuting coordinates and, if needed, swapping the off-points.
vector<Sym> stabilizers(P z,const vector<P>&pts,const vector<Mask>&ms){
 vector<Sym> out;map<P,int> ix;for(int i=5;i<53;i++)ix[norm(pts[i])]=i;
 for(auto q:permutations3())for(int swap=0;swap<2;swap++){
  P zz=perm(z,q),d{1,1,1};if(swap){for(int i=0;i<3;i++)d[i]=iv[zz[i]];}
  P y=zz;if(swap)y=d;if(norm(y)!=z)continue;
  Sym S;for(int j=0;j<3;j++){array<int,16>image;for(int t=0;t<16;t++){
    P w=perm(pts[5+16*j+t],q);for(int i=0;i<3;i++)w[i]=m(w[i]*d[i]);int u=ix.at(norm(w))-5;image[t]=u%16;if(!t)S.dst[j]=u/16;assert(S.dst[j]==u/16);}
   for(int a=0;a<560;a++){Mask k=0;for(Mask s=ms[a];s;s&=s-1)k|=1u<<image[__builtin_ctz(s)];S.map[j][a]=k;}}
  out.push_back(move(S));}
 assert(!out.empty());return out;
}
bool canonical(const vector<Sym>&syms,const vector<Mask>&ms,int a,int b,int c){
 Triple ij{a,b,c};array<Mask,3>x{ms[a],ms[b],ms[c]};
 for(auto&S:syms){array<Mask,3>y;for(int j=0;j<3;j++)y[S.dst[j]]=S.map[j][ij[j]];if(y<x)return false;}return true;
}
int main(int argc,char**argv){
 prep();auto reps=offorbits();if(argc==2&&string(argv[1])=="list"){for(int i=0;i<29;i++)cout<<i<<" "<<reps[i][0]<<" "<<reps[i][1]<<" "<<reps[i][2]<<"\n";return 0;}
 assert(argc>=2);int r=atoi(argv[1]),start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):560;
 assert(0<=r&&r<29&&0<=start&&start<=end&&end<=560);
 prepare_screen();strengthen_multi_types();
 P z=reps[r];vector<P>pts{P{1,0,0},P{0,1,0},P{0,0,1},P{1,1,1},z};
 for(int t=1;t<17;t++)pts.push_back(P{0,1,t});
 for(int t=1;t<17;t++)pts.push_back(P{1,0,t});
 for(int t=1;t<17;t++)pts.push_back(P{1,t,0});
 auto ms=sets(3);assert(ms.size()==560&&pts.size()==53);
 auto syms=stabilizers(z,pts,ms);
 uint64_t B[53]{};int D[53][53]{};static uint64_t C[53][3][560];
 int I[3][560][3]{};
 for(int l=0;l<3;l++)for(int a=0;a<560;a++){int h=0;for(Mask s=ms[a];s;s&=s-1)I[l][a][h++]=5+16*l+__builtin_ctz(s);assert(h==3);}
 P offLine=cross(pts[3],pts[4]);int fixed=0;for(int i=0;i<3;i++)fixed+=dot(offLine,pts[i])==0;
 Mask on[3]{};for(int l=0;l<3;l++)for(int t=0;t<16;t++)if(!dot(offLine,pts[5+16*l+t]))on[l]|=1u<<t;
 int hits[3][560];for(int l=0;l<3;l++)for(int a=0;a<560;a++)hits[l][a]=__builtin_popcount(ms[a]&on[l]);
 for(int i=0;i<53;i++){for(int j=0;j<53;j++)if(i!=j)D[i][j]=slope(quotient(pts[i],pts[j]));
  for(int j=0;j<5;j++)if(i!=j)B[i]+=1ull<<(3*D[i][j]);
  for(int l=0;l<3;l++)for(int a=0;a<560;a++)for(int j:I[l][a])if(i!=j)C[i][l][a]+=1ull<<(3*D[i][j]);
 }
 uint64_t tested=0,canonrows=0,caprows=0,stars=0,arc=0,good=0;
 uint64_t baseAB[53];constexpr uint64_t low=0x9249249249249ULL;
 auto countdirs=[](uint64_t w){return __builtin_popcountll((w|(w>>1)|(w>>2))&0x9249249249249ULL);};
 // low mask has ones at bit positions 0,3,...,51. Check it explicitly.
 uint64_t chk=0;for(int j=0;j<18;j++)chk|=1ull<<(3*j);assert(low==chk);
 for(int a=start;a<end;a++){
  for(int b=0;b<560;b++){
   for(int i=0;i<53;i++)baseAB[i]=B[i]+C[i][0][a]+C[i][1][b];
   for(int c=0;c<560;c++){
    tested++;
    // A fourth five-secant is already impossible (A122); the only
    // non-frame line that can have five points contains both off-points.
    if(fixed+hits[0][a]+hits[1][b]+hits[2][c]>2)continue;
    caprows++;
    if(!canonical(syms,ms,a,b,c))continue;canonrows++;
    uint64_t w3=baseAB[3]+C[3][2][c],w4=baseAB[4]+C[4][2][c];
    int c3=countdirs(w3),c4=countdirs(w4);if(c3==11||c4==11||(c3>=12&&c4>=12))continue;
    int g=c3>=12?3:c4>=12?4:-1;
    if(g>=0){int i=7-g;uint64_t w=i==3?w3:w4;int k=i==3?c3:c4;if(k-(((w>>(3*D[i][g]))&7)==1)>8)continue;}
    const View& v3=lookup(w3);const View& v4=lookup(w4);if(!v3.allowed||!v4.allowed)continue;
    int ids[14]{0,1,2,3,4};int n=5;for(int i:I[0][a])ids[n++]=i;for(int i:I[1][b])ids[n++]=i;for(int i:I[2][c])ids[n++]=i;assert(n==14);
    array<const View*,14> v{};v[3]=&v3;v[4]=&v4;bool ok=true;
    for(int j=5;j<14;j++){int i=ids[j];uint64_t w=baseAB[i]+C[i][2][c];int k=countdirs(w);assert(k<=10);
     if(g>=0&&k-(((w>>(3*D[i][g]))&7)==1)>8){ok=false;break;}const View& u=lookup(w);if(!u.allowed){ok=false;break;}v[j]=&u;
    }if(!ok)continue;stars++;
    int ds[14][14]{};for(int j=3;j<14;j++)if(v[j]->cat)for(int k=3;k<14;k++)if(j!=k&&v[k]->cat)ds[j][k]=D[ids[j]][ids[k]];
    if(!arc_screen(v,ds))continue;arc++;good+=g>=0;
    for(int j=0;j<14;j++)cout<<pts[ids[j]][0]<<' '<<pts[ids[j]][1]<<' '<<pts[ids[j]][2]<<(j==13?'\n':' ');
   }
  }
  if(a%10==0)cerr<<"a="<<a<<" tested="<<tested<<" cap="<<caprows<<" canonical="<<canonrows<<" stars="<<stars<<" arc="<<arc<<" good="<<good<<" cache="<<viewcache.size()<<'\n';
  if(viewcache.size()>1500000)viewcache.clear();
 }
 cerr<<"FINAL orbit="<<r<<" z="<<z[0]<<","<<z[1]<<","<<z[2]<<" stabilizer="<<syms.size()<<" start="<<start<<" end="<<end<<" tested="<<tested<<" cap="<<caprows<<" canonical="<<canonrows<<" stars="<<stars<<" arc="<<arc<<" good="<<good<<"\n";
}
