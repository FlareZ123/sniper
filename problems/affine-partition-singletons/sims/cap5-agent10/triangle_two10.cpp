// Agent10, exact two-vertex triangle geometry for the F17 cap-five simple pair.
// Reuses A122's complete high-center graph catalogs. Stronger multi-crossing
// screen: compare complete projective affine orbits of mass-zero moment vectors.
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
int main(int argc,char**argv){
 prep();prepare_screen();strengthen_multi_types();
 // x=0 side has two chosen vertices; other sides one each.
 // The unique off-frame point is made (1,1,1) by diagonal projectivity.
 vector<P> pts{P{0,0,1},P{0,1,0},P{1,1,1}};
 for(int t=1;t<17;t++)pts.push_back(P{0,1,t});
 for(int t=1;t<17;t++)pts.push_back(P{1,0,t});
 for(int t=1;t<17;t++)pts.push_back(P{1,t,0});
 assert(pts.size()==51);
 auto three=sets(3),four=sets(4);
 assert(three.size()==560&&four.size()==1820);
 vector<vector<Mask>> lists{three,four,four};
 uint64_t B[51]{};int D[51][51]{};
 vector<uint64_t> C[51][3];vector<vector<int>> I[3];
 for(int j=0;j<3;j++)for(Mask s:lists[j]){
  vector<int>v;for(Mask x=s;x;x&=x-1)v.push_back(3+16*j+__builtin_ctz(x));
  I[j].push_back(v);
 }
 for(int i=0;i<51;i++){
  for(int j=0;j<51;j++)if(i!=j)D[i][j]=slope(quotient(pts[i],pts[j]));
  for(int j=0;j<3;j++)if(i!=j)B[i]+=1ull<<(3*D[i][j]);
  for(int l=0;l<3;l++)for(auto&v:I[l]){
   uint64_t z=0;for(int j:v)if(i!=j)z+=1ull<<(3*D[i][j]);C[i][l].push_back(z);
  }
 }
 int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):560;
 assert(0<=start&&start<=end&&end<=560);
 uint64_t tested=0,stars=0,arc=0,good=0;
 for(int a=start;a<end;a++){
  for(int b=0;b<(int)four.size();b++)for(int c=b;c<(int)four.size();c++){
   // y<->z swaps B and C, inverts A; all A are enumerated.
   tested++;
   int ids[14]{0,1,2};int n=3;
   for(int i:I[0][a])ids[n++]=i;
   for(int i:I[1][b])ids[n++]=i;
   for(int i:I[2][c])ids[n++]=i;
   assert(n==14);
   array<const View*,14> v{};bool ok=true;
   // Vertices 0,1 lie on two five-secants, hence c<=7.
   // First screen the unique off-frame point, which may be the sole good center.
   uint64_t z=B[2]+C[2][0][a]+C[2][1][b]+C[2][2][c];
   const View& off=lookup(z);if(!off.allowed)continue;v[2]=&off;
   bool isgood=off.c>=12;
   for(int j=3;j<14;j++){
    int i=ids[j];uint64_t w=B[i]+C[i][0][a]+C[i][1][b]+C[i][2][c];
    const View& L=lookup(w);assert(L.c<=10);
    if(!L.allowed){ok=false;break;}
    if(isgood&&L.c-(((w>>(3*D[i][2]))&7)==1)>8){ok=false;break;}
    v[j]=&L;
   }
   if(!ok)continue;stars++;
   int ds[14][14]{};
   for(int j=2;j<14;j++)if(v[j]->cat)for(int k=2;k<14;k++)
    if(j!=k&&v[k]->cat)ds[j][k]=D[ids[j]][ids[k]];
   if(!arc_screen(v,ds))continue;
   arc++;good+=isgood;
   for(int j=0;j<14;j++)cout<<pts[ids[j]][0]<<' '<<pts[ids[j]][1]<<' '<<pts[ids[j]][2]<<(j==13?'\n':' ');
  }
  cerr<<"a="<<a<<" tested="<<tested<<" stars="<<stars<<" arc="<<arc<<" good="<<good<<" cache="<<viewcache.size()<<'\n';
  if(viewcache.size()>1500000)viewcache.clear();
 }
 cerr<<"FINAL tested="<<tested<<" stars="<<stars<<" arc="<<arc<<" good="<<good<<"\n";
}
