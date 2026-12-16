// Exact all-opposite-Frobenius relative core census with PGL2(F5) ratio orbit
// compression. Reuses pinned field arithmetic and direct witness check.
#define main graphmask_original_main
#include "height_four_quinary_graphmask_agent20.cpp"
#undef main
#include <numeric>
#include <set>
constexpr int ORBITS=16276;
int orb[M];Bits omask[ORBITS];
vector<pair<int,int>> planes,outerplanes;
int orbit_visits=0;
long long theta_count=0,core_live=0,a_core_live=0,b_tests=0,witness_count=0,plane_visits=0;
int coord(int a,int k){while(k--)a/=5;return a%5;}
int dot5(int a,int b){int z=0;for(int i=0;i<3;i++){z+=(a%5)*(b%5);a/=5;b/=5;}return z%5;}
int oratio(int a,int b){int d=diff(a,b);assert(d&&orb[d]>=0);return orb[d];}
void init_orbits(){
 vector<array<int,4>> g;
 for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++){
  if((a*d-b*c)%5==0)continue;
  array<int,4> v{a,b,c,d};int i=0;while(!v[i])i++;if(v[i]==1)g.push_back(v);
 }assert(g.size()==120);
 fill(orb,orb+M,-1);int n=0;
 for(int x=5;x<K;x++)if(orb[logs[x]]<0){
  int z=0;
  for(auto [a,b,c,d]:g){
   int u=addK(scK(x,a),b),v=addK(scK(x,c),d);assert(u&&v);
   int h=diff(logs[u],logs[v]);assert(h);
   if(orb[h]<0){orb[h]=n;z++;}else assert(orb[h]==n);
  }
  assert(z==30);n++;
 }assert(n==ORBITS&&orb[0]==-1);
 for(int i=1;i<M;i++)assert(orb[i]>=0&&orb[i]<n);
 for(int x=5;x<Q;x++)assert(orb[logs[x]]==orb[logs[5]]);
 for(int normal:reps){
  vector<int> v;for(int x:reps)if(dot5(x,normal)==0)v.push_back(x);
  assert(v.size()==6);planes.emplace_back(v[0],v[1]);
 }
 for(int x:reps){int k=0;while(!coord(x,k))k++;for(int y=0;y<Q;y++)if(!coord(y,k))outerplanes.emplace_back(x,y);}
 assert(planes.size()==31&&outerplanes.size()==775);
 mt19937 gen(20261207);shuffle(outerplanes.begin(),outerplanes.end(),gen);
 cout<<"RATIO_ORBITS "<<n<<" plane_reps="<<planes.size()<<" outer_plane_reps="<<outerplanes.size()<<endl;
}
vector<int> corelogs(const vector<int>&f){
 vector<int> a(Q,-1);for(int x=1;x<Q;x++){int z=addK(f[x],th[x]);assert(z);a[x]=logs[z];}return a;
}
void make_masks(const vector<int>&f,const vector<int>&ac,vector<vector<int>>&ao){
 fill(omask,omask+ORBITS,Bits(0));
 for(auto [x,y]:planes)omask[oratio(ac[x],ac[y])]=ALL;
 for(int k=0;k<Q;k++){
  ao[k]=outside(f,k);Bits bit=Bits(1)<<k;
  for(auto [x,y]:outerplanes)omask[oratio(ac[x],ao[k][y])]|=bit;
 }
}
void crosscheck(const vector<int>&ac,const vector<vector<int>>&ao){
 // For one theta, compare exact compressed sets against every unordered
 // projective point pair, for each of the 125 A4 constants.
 vector<Bits> ref(ORBITS,0);vector<int> ap;for(int x:reps)ap.push_back(ac[x]);
 for(int k=0;k<Q;k++){auto aa=comb(ap,ao[k]);assert(aa.size()==156);Bits bit=Bits(1)<<k;
  for(int i=0;i<156;i++)for(int j=0;j<i;j++)ref[oratio(aa[i],aa[j])]|=bit;
 }
 for(int j=0;j<ORBITS;j++)assert(ref[j]==omask[j]);
 cout<<"ALL_PAIR_ORBIT_MASK_CROSSCHECK PASS"<<endl;
}
Bits try_extension(const vector<int>&f,const vector<int>&bc,const int base[Q],int l,Bits live){
 int cache[Q];fill(cache,cache+Q,-1);
 for(auto [x,y]:outerplanes){
  int& z=cache[y];if(z<0){int u=base[y];z=logs[u-u%Q+ad[u%Q][ad[f[y]][l]]];assert(z>=0);}
  live&=~omask[oratio(bc[x],z)];plane_visits++;if(!live)break;
 }
 return live;
}
void opposite_theta(int theta,bool verify){
 settheta(theta);auto fa=graph(0,1,0),ac=corelogs(fa);
 vector<vector<int>> ao(Q);make_masks(fa,ac,ao);
 if(verify)crosscheck(ac,ao);
 for(int c=1;c<5;c++){
  auto f=graph(0,0,c),bc=corelogs(f);
  Bits live=ALL;for(auto [x,y]:planes)live&=~omask[oratio(bc[x],bc[y])];
  if(!live)continue;
  core_live++;a_core_live+=pop(live);
  for(int e:reps){
   int base[Q],s=scK(th2,e);for(int y=0;y<Q;y++)base[y]=addK(s,th[y]);
   for(int l=0;l<Q;l++){
    b_tests++;Bits ok=try_extension(f,bc,base,l,live);
    if(!ok)continue;
    vector<int> ap,bp,bo;for(int x:reps){ap.push_back(ac[x]);bp.push_back(bc[x]);}
    for(int y=0;y<Q;y++){int u=base[y];bo.push_back(logs[u-u%Q+ad[u%Q][ad[f[y]][l]]]);}
    auto bb=comb(bp,bo);
    for(int k=0;k<Q;k++)if((ok>>k)&1){direct(comb(ap,ao[k]),bb);witness_count++;cout<<"WITNESS theta="<<theta<<" k="<<k<<" c="<<c<<" e="<<e<<" l="<<l<<endl;}
   }
  }
 }
 theta_count++;
}
int main(int argc,char**argv){
 init();init_orbits();
 auto ts=theta_orbits();int lo=argc>1?stoi(argv[1]):0,hi=argc>2?stoi(argv[2]):100;
 assert(lo>=0&&hi>lo&&hi<=(int)ts.size());
 for(int i=lo;i<hi;i++){opposite_theta(ts[i],i==lo);if(i==lo||(i-lo+1)%100==0||i+1==hi)cout<<"PROGRESS range="<<lo<<":"<<hi<<" i="<<i<<" theta="<<theta_count<<" core_live="<<core_live<<" a_core_live="<<a_core_live<<" b_tests="<<b_tests<<" visits="<<plane_visits<<" witnesses="<<witness_count<<endl;}
 assert(theta_count==hi-lo&&b_tests==core_live*31*125);
 cout<<"TOTAL range="<<lo<<":"<<hi<<" theta="<<theta_count<<" core_live="<<core_live<<" a_core_live="<<a_core_live<<" b_tests="<<b_tests<<" visits="<<plane_visits<<" witnesses="<<witness_count<<endl;
}
