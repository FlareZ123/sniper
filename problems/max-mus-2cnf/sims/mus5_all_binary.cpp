// Exact maximum number of MUSs of 20 distinct binary 2-CNF clauses on five variables.
// Occupancy orbits under S5; sign-choice orbits under occupancy stabilizer x (C2)^5.
// g++ -O3 -march=native -std=c++20 -fopenmp mus5_all_binary.cpp -o mus5
#include <bits/stdc++.h>
#include <omp.h>
using namespace std;using U=uint32_t;using V=uint64_t;
constexpr int NP=10,NV=5,ALL=9765625;
int p5[NP],pairid[5][5],pairs[NP][2];
vector<array<int,5>> permutations;vector<array<int,NP>> perm_pair;
vector<int> types[5];int mask_index[5][16];
V false_mask[32];
struct Pattern{int id,orbit;array<uint8_t,10> occ;};
vector<Pattern> patterns;
void init(){
 p5[0]=1;for(int i=1;i<NP;i++)p5[i]=p5[i-1]*5;
 int z=0;for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){pairid[i][j]=pairid[j][i]=z;pairs[z][0]=i;pairs[z++][1]=j;}
 for(int x=0;x<16;x++){int k=__builtin_popcount(x);mask_index[k][x]=types[k].size();types[k].push_back(x);}
 array<int,5> p{0,1,2,3,4};do{permutations.push_back(p);array<int,NP> pp;for(int i=0;i<NP;i++)pp[i]=pairid[p[pairs[i][0]]][p[pairs[i][1]]];perm_pair.push_back(pp);}while(next_permutation(p.begin(),p.end()));
 for(int x=0;x<32;x++)for(int k=0;k<NP;k++){int i=pairs[k][0],j=pairs[k][1];int f=2*((x>>i)&1)+((x>>j)&1);false_mask[x]|=1ull<<(4*k+f);}
 vector<bool> seen(ALL);
 for(int id=0;id<ALL;id++){
  if(seen[id])continue;int x=id,s=0;array<uint8_t,10>a;for(int i=0;i<NP;i++){a[i]=x%5;x/=5;s+=a[i];}if(s!=20)continue;
  int count=0;for(auto &p:perm_pair){int dst=0;for(int i=0;i<NP;i++)dst+=a[i]*p5[p[i]];if(!seen[dst]){seen[dst]=true;count++;}}
  assert(count&&seen[id]);patterns.push_back({id,count,a});
 }
}
struct Search{
 V edges[32];U cc[40];int ne;uint64_t nodes=0;
 int dfs(U Uc,V A,int k,const U *priv){
  nodes++;if(!Uc)return 1;
  for(V aa=A;aa;aa&=aa-1){int i=__builtin_ctzll(aa);U v=cc[i];if(!(v&Uc)){A&=~(1ull<<i);continue;}for(int j=0;j<k;j++)if(!(priv[j]&~v)){A&=~(1ull<<i);break;}}
  V E=0;int best=100;for(U uu=Uc;uu;uu&=uu-1){int j=__builtin_ctz(uu);V f=edges[j]&A;int n=__builtin_popcountll(f);if(n<best){best=n;E=f;if(n==0)return 0;if(n==1)break;}}
  int ans=0;for(;E;E&=E-1){int i=__builtin_ctzll(E);A&=~(1ull<<i);U v=cc[i],pp[20];for(int j=0;j<k;j++)pp[j]=priv[j]&~v;pp[k]=Uc&v;ans+=dfs(Uc&~v,A,k+1,pp);}return ans;
 }
 int score(V F){
  V a[32];for(int i=0;i<32;i++){a[i]=false_mask[i]&F;if(!a[i])return 0;}
  ne=0;for(int i=0;i<32;i++){bool keep=true;for(int j=0;j<32;j++)if(i!=j&&(a[j]&a[i])==a[j]&&(a[j]!=a[i]||j<i)){keep=false;break;}if(keep)edges[ne++]=a[i];}
  memset(cc,0,sizeof(cc));for(int j=0;j<ne;j++)for(V a=edges[j];a;a&=a-1)cc[__builtin_ctzll(a)]|=1u<<j;
  return dfs(ne==32?~0u:(1u<<ne)-1,F,0,nullptr);
 }
};
struct Result{uint64_t raw,reps,ext,nodes;int best;V witness;};
Result run(const Pattern &P){
 const auto&a=P.occ;int pw[10],rad[10],tot=1;for(int i=0;i<10;i++){pw[i]=tot;rad[i]=types[a[i]].size();tot*=rad[i];}
 vector<array<int,60>> group;int stab=0;
 for(int j=0;j<(int)permutations.size();j++){
  auto&p=permutations[j];auto&pp=perm_pair[j];bool ok=true;for(int i=0;i<10;i++)if(a[i]!=a[pp[i]]){ok=false;break;}if(!ok)continue;stab++;
  for(int s=0;s<32;s++){
   array<int,60> g{};
   for(int i=0;i<10;i++){
    int x=pairs[i][0],y=pairs[i][1],dest=pp[i];for(int k=0;k<rad[i];k++){
     int m=types[a[i]][k],r=0;
     for(int b=0;b<4;b++)if(m>>b&1){int u=(b>>1)^((s>>x)&1),v=(b&1)^((s>>y)&1);if(p[x]>p[y])swap(u,v);r|=1<<(2*u+v);}
     g[6*i+k]=mask_index[a[dest]][r]*pw[dest];
    }
   }
   group.push_back(g);
  }
 }
 assert(stab*P.orbit==120);vector<bool> vis(tot);uint64_t reps=0,covered=0,ext=0;int mx=-1;V bestmask=0;Search S;
 for(int id=0;id<tot;id++)if(!vis[id]){
  int x=id,d[10];V F=0;for(int i=0;i<10;i++){d[i]=x%rad[i];x/=rad[i];F|=V(types[a[i]][d[i]])<<(4*i);}
  int n=0;for(auto&g:group){int dst=0;for(int i=0;i<10;i++)dst+=g[6*i+d[i]];if(!vis[dst]){vis[dst]=true;n++;}}
  assert(n&&vis[id]);covered+=n;reps++;
  int v=S.score(F);if(v>mx){mx=v;ext=n;bestmask=F;}else if(v==mx){ext+=n;bestmask=min(bestmask,F);}
 }
 assert(covered==(uint64_t)tot);
 return{uint64_t(tot),reps,ext,S.nodes,mx,bestmask};
}
int main(int argc,char**argv){
 init();uint64_t raw=0;for(auto &P:patterns){uint64_t k=P.orbit;for(auto a:P.occ)k*=types[a].size();raw+=k;}cout<<"PATTERNS "<<patterns.size()<<" RAW "<<raw<<endl;assert(raw==137846528820ull);
 if(argc==2&&string(argv[1])=="list"){for(int i=0;i<(int)patterns.size();i++){auto&P=patterns[i];uint64_t n=1;for(auto a:P.occ)n*=types[a].size();cout<<i<<" "<<P.id<<" "<<P.orbit<<" "<<n<<"\n";}return 0;}
 int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):patterns.size();assert(0<=start&&start<=end&&end<=(int)patterns.size());
 vector<int> order;for(int i=start;i<end;i++)order.push_back(i);auto weight=[&](int i){uint64_t n=1;for(auto a:patterns[i].occ)n*=types[a].size();return n*patterns[i].orbit;};sort(order.begin(),order.end(),[&](int i,int j){return weight(i)>weight(j);});
 uint64_t covered=0,reps=0,nodes=0,ext=0;int best=-1;V witness=0;auto begin=chrono::steady_clock::now();
 #pragma omp parallel for schedule(dynamic,1)
 for(int q=0;q<(int)order.size();q++){
  int i=order[q];auto&P=patterns[i];auto r=run(P);
  #pragma omp critical
  {covered+=r.raw*P.orbit;reps+=r.reps;nodes+=r.nodes;if(r.best>best){best=r.best;ext=r.ext*P.orbit;witness=r.witness;}else if(r.best==best){ext+=r.ext*P.orbit;witness=min(witness,r.witness);}
   cout<<"ROW "<<i<<" "<<P.id<<" "<<P.orbit<<" "<<r.raw<<" "<<r.reps<<" "<<r.best<<" "<<r.ext<<" "<<hex<<r.witness<<dec<<" "<<r.nodes<<"\n";cout.flush();}
 }
 cout<<"TOTAL "<<start<<" "<<end<<" covered "<<covered<<" reps "<<reps<<" best "<<best<<" ext "<<ext<<" witness "<<hex<<witness<<dec<<" nodes "<<nodes<<" secs "<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<endl;
}
