// Local multi-unpairing interpolation: no pair-prefix search.
#define main puncture48_main
#include "PunctureDirect48.cpp"
#undef main
#include <numeric>
#include <iomanip>
#include <set>
#include <functional>
using Counts=array<array<uint8_t,625>,2>;
using GroupCounts=array<array<uint8_t,625>,16>;
static constexpr int MAXK=6;
vector<Vec> evals[MAXK+1];
int sizeBasis[MAXK+1];
uint64_t tests[MAXK+1],collisions[MAXK+1],passes[MAXK+1],footprints[MAXK+1];
vector<vector<int>> flats[5];
int minSupport(int n,int d){if(d>=4*n)return 1;int a=d/4,b=d%4,z=5-b;for(int j=0;j<n-a-1;j++)z*=5;return z;}
void flatprep(){
 vector<int> reps;for(int x=1;x<625;x++){for(int k=0;k<4;k++)if(digits[x][k]){if(digits[x][k]==1)reps.push_back(x);break;}}assert(reps.size()==156);
 int scale[5][625];for(int c=0;c<5;c++)for(int x=0;x<625;x++){V4 v;for(int j=0;j<4;j++)v[j]=c*digits[x][j]%5;scale[c][x]=encode(v);}
 for(int r:reps){vector<int> v;for(int c=0;c<5;c++)v.push_back(scale[c][r]);flats[1].push_back(v);}
 set<vector<int>> seen;for(int i=0;i<156;i++)for(int j=i+1;j<156;j++){vector<int> v;for(int a=0;a<5;a++)for(int b=0;b<5;b++)v.push_back(add[scale[a][reps[i]]][scale[b][reps[j]]]);sort(v.begin(),v.end());assert(unique(v.begin(),v.end())==v.end());seen.insert(move(v));}assert(seen.size()==806);for(const auto&v:seen)flats[2].push_back(v);
 for(int r:reps){vector<int> v;for(int x=0;x<625;x++){int z=0;for(int j=0;j<4;j++)z+=digits[r][j]*digits[x][j];if(z%5==0)v.push_back(x);}assert(v.size()==125);flats[3].push_back(v);}
}
bool supportGate(const array<uint8_t,625>&a,int H,int d){
 array<uint8_t,625> allowed{};int n=0;for(int s=0;s<625;s++){allowed[s]=!a[s]||s==0||s==H;n+=allowed[s];}if(n<minSupport(4,d))return false;
 for(int dim=1;dim<=3;dim++){int m=minSupport(dim,d);if(m==1)continue;for(const auto&v:flats[dim]){int k=0;for(int s:v)k+=allowed[s];if(k<m)return false;}}return true;
}

void evalprep(){
 for(int k=0;k<=MAXK;k++){
  vector<V4> e;
  for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++){
   int deg=a+b+c+d;
   if(deg<=3+k && (deg%2)==((13-k)%2))e.push_back({a,b,c,d});
  }
  sizeBasis[k]=e.size();evals[k].resize(625);
  for(int v=0;v<625;v++){
   for(auto exp:e){int z=1;for(int j=0;j<4;j++)for(int t=0;t<exp[j];t++)z=z*digits[v][j]%5;evals[k][v].push_back(z);}
   evals[k][v].push_back(0);
  }
 }
}
Counts insertLocal(const Counts&old,int x){
 Counts next=old;
 for(int t=0;t<2;t++)for(int s=0;s<625;s++)if(old[t][s]){
  int p=add[s][x];next[1-t][p]=min(2,int(next[1-t][p])+int(old[t][s]));
 }
 return next;
}
GroupCounts insertGlobal(const GroupCounts&old,int g,int x){
 GroupCounts next=old;
 for(int t=0;t<16;t++)for(int s=0;s<625;s++)if(old[t][s]){
  int p=add[s][x];next[t^g][p]=min(2,int(next[t^g][p])+int(old[t][s]));
 }
 return next;
}
Counts initlocal(const Tuple&y,int g){
 Counts a{};a[0][0]=1;
 // Enumerate all outside masks with binary sum 0 or g.
 for(int mask=1;mask<(1<<12);mask++)if(!(mask>>g&1)){
  int b=0,s=0;for(int j=0;j<12;j++)if(mask>>j&1){b^=j+4;s=add[s][y[j]];}
  if(b==0||b==g+4){auto &v=a[b!=0][s];v=min(2,int(v)+1);}
 }
 return insertLocal(a,y[g]);
}
// All zero-binary-sum subset targets of the expanded singleton list.
// A proper subset with sum 0 or the total is already impossible.
// Otherwise centered parity and degree <=3+k give an exact linear test.
bool feasible(const array<uint8_t,625>&a,int H,int k){
 assert(k>=0&&k<=MAXK);tests[k]++;
 if(H==0||a[0]!=1||a[H]!=1){collisions[k]++;return false;}
 if(!supportGate(a,H,3+k)){footprints[k]++;return false;}
 int c=mul3[H];int n=sizeBasis[k];Lin sys(n);
 Vec row=evals[k][c];row[n]=1;
 if(!sys.push(move(row)))return false;
 // Complement pairs have the same zero target; only one evaluation needed.
 for(int s=0;s<625;s++)if(a[s]&&s!=0&&s!=H){
  int v=add[c][neg[s]];
  if(v>neg[v])continue;
  if(!sys.push(evals[k][v]))return false;
 }
 passes[k]++;return true;
}
struct Profile { vector<int> extra; int total; };
struct LocalSearch {
 const vector<int>&D; int stop; vector<vector<Profile>> good;
 LocalSearch(const vector<int>&d,int k):D(d),stop(k),good(k+1){}
 void rec(const Counts&a,int H,int k,int lower,vector<int>&seq){
  good[k].push_back({seq,H});if(k==stop)return;
  for(int i=lower;i<(int)D.size();i++){
   auto b=insertLocal(a,D[i]);int U=add[H][D[i]];
   for(int j=i;j<(int)D.size();j++){
    auto c=insertLocal(b,D[j]);int V=add[U][D[j]];
    if(!feasible(c[0],V,k+1))continue;
    seq.push_back(D[i]);seq.push_back(D[j]);rec(c,V,k+1,j,seq);seq.pop_back();seq.pop_back();
   }
  }
 }
};
GroupCounts initglobal(const Tuple&y){
 GroupCounts a{};a[0][0]=1;for(int g=0;g<12;g++)a=insertGlobal(a,g+4,y[g]);return a;
}
using SmallCounts=array<array<uint8_t,625>,4>;
SmallCounts insertSmall(const SmallCounts&old,int toggle,int x){
 SmallCounts next=old;for(int t=0;t<4;t++)for(int s=0;s<625;s++)if(old[t][s]){int p=add[s][x];next[t^toggle][p]=min(2,int(next[t^toggle][p])+int(old[t][s]));}return next;
}
uint64_t jointTests=0,jointPass=0;
bool joint(const GroupCounts&base,int H,int g,const vector<Profile>&A,int h,const vector<Profile>&B){
 SmallCounts start{base[0],base[g+4],base[h+4],base[(g+4)^(h+4)]};
 for(const auto&a:A){auto c=start;int U=H;for(int x:a.extra){c=insertSmall(c,1,x);U=add[U][x];}
  for(const auto&b:B){auto d=c;int V=U;for(int x:b.extra){d=insertSmall(d,2,x);V=add[V][x];}
   jointTests++;if(feasible(d[0],V,(a.extra.size()+b.extra.size())/2)){jointPass++;return true;}
  }
 }
 return false;
}
// A count allocation is forbidden if it contains every lower-bound entry
// of an independently infeasible exposed block. No pair sum search is used.
using Block=vector<pair<int,int>>;
using Profiles=vector<vector<vector<Profile>>>;
uint64_t blockTests=0,blockNodes=0;
bool blockRec(const GroupCounts&a,int H,int k,const Block&B,size_t i,const Profiles&all){
 if(i==B.size())return true;
 auto [g,m]=B[i];for(const auto&p:all[g][m]){
  auto b=a;int U=H;for(int x:p.extra){b=insertGlobal(b,g+4,x);U=add[U][x];}
  blockNodes++;if(!feasible(b[0],U,k+m))continue;
  if(blockRec(b,U,k+m,B,i+1,all))return true;
 }
 return false;
}
bool blockFeasible(const GroupCounts&base,int H,Block B,const Profiles&all){
 blockTests++;
 if(B.size()==2){auto [g,a]=B[0];auto [h,b]=B[1];return joint(base,H,g,all[g][a],h,all[h][b]);}
 sort(B.begin(),B.end(),[&](auto a,auto b){return all[a.first][a.second].size()<all[b.first][b.second].size();});
 return blockRec(base,H,0,B,0,all);
}
bool allocation(const vector<int>&maxM,const vector<Block>&bans,vector<int>&out){
 array<int,13> suffix{};for(int g=11;g>=0;g--)suffix[g]=suffix[g+1]+maxM[g];
 out.assign(12,0);
 function<bool(int,int)> rec=[&](int g,int rem){
  if(rem<0||rem>suffix[g])return false;
  if(g==12)return rem==0;
  for(int m=min(maxM[g],rem);m>=0;m--){
   out[g]=m;bool bad=false;
   for(const auto&B:bans){if(B.back().first>g)continue;bool all=true;for(auto [h,t]:B)if(out[h]<t){all=false;break;}if(all){bad=true;break;}}
   if(!bad&&rec(g+1,rem-m))return true;
  }
  out[g]=0;return false;
 };return rec(0,13);
}
struct Candidate{Block B;uint64_t cost;};
// Enumerate count allocations lazily. Test small exposed blocks, adding
// monotone forbidden count patterns only after an exhaustive block failure.
bool generic(const GroupCounts&base,int H,const vector<int>&maxM,const Profiles&all,int maxBlock,uint64_t costCap){
 vector<Block>bans;set<Block>positive;vector<int>m;uint64_t loops=0;
 while(allocation(maxM,bans,m)){
  loops++;vector<Candidate>todo;
  Block B;
  function<void(int,int,int,uint64_t)> gen=[&](int from,int left,int k,uint64_t cost){
   if(!left){if(!positive.count(B))todo.push_back({B,cost});return;}
   for(int g=from;g<12;g++)if(m[g]&&k+m[g]<=MAXK){
    uint64_t n=all[g][m[g]].size();assert(n>0);
    if(cost>costCap/n)continue;
    B.push_back({g,m[g]});gen(g+1,left-1,k+m[g],cost*n);B.pop_back();
   }
  };
  for(int s=2;s<=maxBlock;s++)gen(0,s,0,1);
  sort(todo.begin(),todo.end(),[](const Candidate&a,const Candidate&b){if(a.cost!=b.cost)return a.cost<b.cost;return a.B.size()<b.B.size();});
  bool changed=false;
  for(const auto&c:todo){
   if(blockFeasible(base,H,c.B,all)){positive.insert(c.B);continue;}
   bans.push_back(c.B);changed=true;break;
  }
  if(!changed){cout<<" residual";for(int a:m)cout<<" "<<a;cout<<" bans "<<bans.size()<<" loops "<<loops;return false;}
 }
 cout<<" excluded bans "<<bans.size()<<" loops "<<loops;return true;
}
int main(int argc,char**argv){
 assert(argc>=2);prep();evalprep();flatprep();int stop=argc>2?stoi(argv[2]):3;
 assert(stop>=1&&stop<=MAXK);
 string mode=argc>5?argv[5]:"aligned";assert(mode=="aligned"||mode=="generic");
 int maxBlock=argc>6?stoi(argv[6]):3;uint64_t costCap=argc>7?stoull(argv[7]):50000;assert(maxBlock>=2&&maxBlock<=6&&costCap>0);
 ifstream in(argv[1]);assert(in);string line;int cid=-1,from=argc>3?stoi(argv[3]):0,to=argc>4?stoi(argv[4]):1000000000;uint64_t domains=0,done=0;
 while(getline(in,line)){
  if(line.empty())continue;cid++;if(cid<from)continue;if(cid>=to)break;done++;istringstream is(line);Tuple y;for(int&x:y){is>>x;assert(is&&x>=0&&x<625);}int tmp;assert(!(is>>tmp));
  int H=0;for(int x:y)H=add[H][x];int sumMax=0;bool capped=false;
  vector<vector<vector<Profile>>> all(12);vector<int> maxM(12);
  cout<<"case "<<cid;
  if(mode=="generic"&&!feasible(initglobal(y)[0],H,0)){cout<<" base_excluded\n"<<flush;continue;}
  for(int g=0;g<12;g++){
   int r,n;auto D=domain(y,g,r,n);domains+=D.size();
   auto a=initlocal(y,g);assert(feasible(a[0],H,0));
   LocalSearch L(D,stop);vector<int>seq;L.rec(a,H,0,0,seq);
   int m=0;for(int k=1;k<=stop;k++)if(!L.good[k].empty())m=k;
   sumMax+=m;capped|=m==stop;maxM[g]=m;all[g]=move(L.good);
   cout<<" g"<<g<<":"<<D.size()<<":"<<m<<":";
   for(int k=1;k<=stop;k++){if(k>1)cout<<",";cout<<all[g][k].size();}
  }
  cout<<" sum "<<sumMax<<" capped "<<capped;
  if(!capped&&sumMax>=13&&mode=="generic"){generic(initglobal(y),H,maxM,all,maxBlock,costCap);}
  if(!capped&&sumMax>=13&&mode=="aligned"){
   auto base=initglobal(y);int total=0;cout<<" twin";
   for(int g=0;g<12;g+=2){int h=g+1;assert(y[g]==y[h]);int best=max(maxM[g],maxM[h]);
    // Heredity: if sum k is impossible, every higher joint count is impossible.
    for(int k=best+1;k<=maxM[g]+maxM[h];k++){bool yes=false;
     for(int a=max(1,k-maxM[h]);a<=min(maxM[g],k-1);a++){
      int b=k-a;assert(k<=MAXK);
      if(joint(base,H,g,all[g][a],h,all[h][b])){yes=true;break;}
     }
     if(!yes)break;best=k;
    }
    total+=best;cout<<" "<<best;
   }
   cout<<" twinSum "<<total;
  }
  cout<<"\n"<<flush;
 }
 cerr<<"cases "<<done<<" raw domains "<<domains<<" joint tests "<<jointTests<<" joint passes "<<jointPass<<" block tests "<<blockTests<<" block nodes "<<blockNodes<<"\n";
 for(int k=0;k<=stop;k++)cerr<<"k "<<k<<" basis "<<sizeBasis[k]<<" tests "<<tests[k]<<" collisions "<<collisions[k]<<" footprint "<<footprints[k]<<" passes "<<passes[k]<<"\n";
}
