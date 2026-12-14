#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
constexpr int Z=8,N=11,FULL=(1<<14)-1;
using U=array<int,Z>;
struct Profile {array<int,N> u{};int c=0;};
struct Row {int mask,r;U u;int supp,roots=0,loops=0;};
int pc(int x){return __builtin_popcount((unsigned)x);}
int C2(int x){return x*(x-1)/2;}
vector<Profile> profiles(int h,int L,int r){
 vector<Profile> out;int p=h+r,total=L-r;
 if(total<0)return out;
 vector<int> part;
 function<void(int,int)> rec=[&](int left,int hi){
  if(!left){Profile a;for(int j=0;j<p;j++)a.u[j]=1+(j<(int)part.size()?part[j]:0);a.c=C2(p)-C2(h);for(int i=0;i<(int)part.size();i++)for(int j=i+1;j<(int)part.size();j++)a.c+=min(part[i],part[j]);out.push_back(a);return;}
  for(int k=min(left,hi);k>=1;k--){part.push_back(k);rec(left-k,k);part.pop_back();}
 };
 rec(total,total);return out;
}
struct Search {
 int idx,rescue;U s,h,L;vector<pair<int,int>> off;vector<int> bysrc[Z];
 vector<Row> rows;array<int,1<<14> rowid;
 vector<Profile> opt[Z];Profile p[Z];int need[Z][6]{};
 vector<int> roots[Z];int ord[Z],rootrow[Z],looprow[3];
 int loopmask[1<<14]{};int suffixmax[Z+1]{},suffixmin[Z+1]{};
 uint64_t profilecount=0,rootnodes=0,leaves=0,passprofiles=0;bool stopFirst=false,found=false;set<array<U,N>> survivors;
 Search(int i,U ss,int rr):idx(i),rescue(rr),s(ss){
  rowid.fill(-1);for(int z=0;z<Z;z++){h[z]=12-pc(s[z]);L[z]=0;}
  for(int b=0;b<Z;b++)for(int z=0;z<Z;z++)if(z!=b&&(s[b]>>z&1)){bysrc[b].push_back(off.size());off.emplace_back(b,z);L[z]++;}
  assert(off.size()==14);for(int z=0;z<Z;z++)opt[z]=profiles(h[z],L[z],z==rescue);
 }
 // label z is the row's root (kind=0) or its selected rank-one loop (kind=1).
 // If all three rank-one loop colors are known, any other row has rank>=2
 // in each selected color, so d<=3 there, and u<=the third mixed value.
 bool feasible(const Row&a,int z,int kind,int selected=0){
  U lo=a.u,hi=a.u;
  if(!a.u[z])return false;
  for(int w=0;w<Z;w++)if(a.u[w]){
   if(w==z){lo[w]+=kind?4:5;hi[w]+=kind?5:6;}
   else hi[w]+=(selected>>w&1)?3:4;
  }
  for(int st=lo[0];st<=min(6,hi[0]);st++){
   if(st+pc(a.supp&s[0]&~1)>9)continue;
   int sl=st,sh=st;bool ok=true;
   for(int w=1;w<Z;w++){
    int q=9-st-pc(a.supp&s[w]&~1&~(1<<w));if(q<0){ok=false;break;}
    int v=q<h[w]?min(hi[w],q):hi[w];if(v<lo[w]){ok=false;break;}sl+=lo[w];sh+=v;
   }
   if(ok&&sl<=19&&19<=sh)return true;
  }return false;
 }
 void genrows(int b,int mask,U u,int own){
  if(b==Z){int rmask=0,supp=0;for(int z=0;z<Z;z++)if(u[z]){supp|=1<<z;if(!(own>>z&1))rmask|=1<<z;}
   if(rmask&~(1<<rescue))return;
   Row a{mask,bool(rmask),u,supp};for(int z=0;z<Z;z++){if(feasible(a,z,0))a.roots|=1<<z;if(feasible(a,z,1))a.loops|=1<<z;}
   if(a.roots||a.loops){rowid[mask]=rows.size();rows.push_back(a);}return;
  }
  U v=u;v[b]++;genrows(b+1,mask,v,own|(1<<b));
  for(int j:bysrc[b]){v=u;v[off[j].second]++;genrows(b+1,mask|(1<<j),v,own);}
 }
 bool addrow(const Row&a,int sign){
  if(sign<0)for(int z=0;z<Z;z++)if(!need[z][a.u[z]])return false;
  for(int z=0;z<Z;z++)need[z][a.u[z]]+=sign;return true;
 }
 bool finalcheck(){
  // All 11 rows have the exact mixed histograms for this profile. Assign the
  // three non-root rows distinct rank-one loop colors. The selected colors
  // cannot have another rank-one row, so tighten mixed and AA bounds elsewhere.
  for(int a=0;a<Z;a++)if(loopmask[rows[looprow[0]].mask]>>a&1)
   for(int b=0;b<Z;b++)if(a!=b&&(loopmask[rows[looprow[1]].mask]>>b&1))
    for(int c=0;c<Z;c++)if(c!=a&&c!=b&&(loopmask[rows[looprow[2]].mask]>>c&1)){
     int sel=(1<<a)|(1<<b)|(1<<c);int labs[3]={a,b,c};bool ok=true;
     for(int z=0;z<Z&&ok;z++){const Row& x=rows[rootrow[z]];for(int w=0;w<Z;w++)if(w!=z&&(sel>>w&1)&&x.u[w]>p[w].u[2])ok=false;if(ok&&!feasible(x,z,0,sel))ok=false;}
     for(int j=0;j<3&&ok;j++){const Row&x=rows[looprow[j]];for(int w=0;w<Z;w++)if(w!=labs[j]&&(sel>>w&1)&&x.u[w]>p[w].u[2])ok=false;if(ok&&!feasible(x,labs[j],1,sel))ok=false;}
     if(ok){found=true;leaves++;array<U,N> uu;for(int z=0;z<Z;z++)uu[z]=rows[rootrow[z]].u;for(int j=0;j<3;j++)uu[Z+j]=rows[looprow[j]].u;sort(uu.begin(),uu.end());survivors.insert(uu);return true;}
    }return false;
 }
 bool tail(int depth,int rest,int res,int prev){
  if(depth==3){if(rest||res!=1)return false;return finalcheck();}
  if(depth==2){if(rest<prev||rowid[rest]<0||!loopmask[rest])return false;int i=rowid[rest];const Row&x=rows[i];if(res+x.r!=1||!addrow(x,-1))return false;looprow[depth]=i;bool q=tail(depth+1,0,res+x.r,rest);addrow(x,1);return q;}
  // Sorted masks quotient the permutation of the three nonroot rows. Empty
  // masks can repeat because they represent different physical default rows.
  for(int m=rest;;m=(m-1)&rest){
   if(m>=prev&&rowid[m]>=0&&loopmask[m]){int i=rowid[m];const Row&x=rows[i];if(res+x.r<=1&&addrow(x,-1)){looprow[depth]=i;bool q=tail(depth+1,rest^m,res+x.r,m);addrow(x,1);if(q&&stopFirst)return true;}}
   if(!m)break;
  }return false;
 }
 bool dfs(int depth,int rest,int res){
  rootnodes++;
  if(depth==Z)return tail(0,rest,res,0);
  int z=ord[depth];
  for(int i:roots[z]){const Row&x=rows[i];if((x.mask&rest)!=x.mask||res+x.r>1||!addrow(x,-1))continue;
   rootrow[z]=i;bool q=dfs(depth+1,rest^x.mask,res+x.r);addrow(x,1);if(q&&stopFirst)return true;
  }return false;
 }
 bool testprofile(){
  profilecount++;for(int z=0;z<Z;z++){roots[z].clear();ord[z]=z;fill(need[z],need[z]+6,0);for(int v:p[z].u)need[z][v]++;}
  for(int i=0;i<(int)rows.size();i++){
   const Row&x=rows[i];int excess=0;bool valid=true;for(int z=0;z<Z;z++){if(!need[z][x.u[z]]){valid=false;break;}if(x.u[z]>p[z].u[1])excess|=1<<z;}
   loopmask[x.mask]=0;if(!valid||pc(excess)>1)continue;
   for(int z=0;z<Z;z++)if(x.roots>>z&1&&x.u[z]==p[z].u[0]&&!(excess&~(1<<z)))roots[z].push_back(i);
   if(!excess)for(int z=0;z<Z;z++)if(x.loops>>z&1&&x.u[z]==p[z].u[1])loopmask[x.mask]|=1<<z;
  }
  for(int z=0;z<Z;z++){if(roots[z].empty())return false;sort(roots[z].begin(),roots[z].end(),[&](int i,int j){int a=pc(rows[i].mask),b=pc(rows[j].mask);return a!=b?a>b:rows[i].mask<rows[j].mask;});}
  sort(ord,ord+Z,[&](int a,int b){return roots[a].size()<roots[b].size();});
  bool q=dfs(0,FULL,0);if(q)passprofiles++;return q;
 }
 bool choose(int z,int c){
  if(z==Z)return c==12&&testprofile();
  if(c+suffixmin[z]>12||c+suffixmax[z]<12)return false;
  for(auto &a:opt[z]){p[z]=a;if(choose(z+1,c+a.c)&&stopFirst)return true;}return false;
 }
 bool solve(){
  for(int z=0;z<Z;z++)if(opt[z].empty())return false;
  for(int z=Z-1;z>=0;z--){int mi=100,ma=0;for(auto&a:opt[z]){mi=min(mi,a.c);ma=max(ma,a.c);}suffixmin[z]=suffixmin[z+1]+mi;suffixmax[z]=suffixmax[z+1]+ma;}
  if(suffixmin[0]>12||suffixmax[0]<12)return false;
  genrows(0,0,U{},0);choose(0,0);return found;
 }
};
int main(int argc,char**argv){int i=0,tested=0,surv=0;U s;while(cin>>s[0]){for(int j=1;j<Z;j++)cin>>s[j];if(argc>1&&i<stoi(argv[1])){i++;continue;}if(argc>2&&i>=stoi(argv[2]))break;
 U h,L{};for(int z=0;z<Z;z++){h[z]=12-pc(s[z]);for(int b=0;b<Z;b++)if(b!=z&&s[b]>>z&1)L[z]++;}
 int maxNo=0;for(int z=0;z<Z;z++)maxNo+=C2(L[z]);assert(maxNo<=9);
 for(int r=0;r<Z;r++)if(h[r]<11&&L[r]&&(!L[0]||(r==0&&L[0]==1))){int mx=h[r]+C2(L[r]-1);for(int z=0;z<Z;z++)if(z!=r)mx+=C2(L[z]);if(mx<12)continue;
  Search a(i,s,r);bool q=a.solve();tested++;surv+=q;cout<<i<<' '<<r<<' '<<q<<' '<<a.profilecount<<' '<<a.rootnodes<<' '<<a.rows.size()<<' '<<a.leaves<<endl;
  if(q){cerr<<"SURV "<<i<<' '<<r<<" patterns "<<a.survivors.size()<<'\n';for(auto &u:a.survivors){cout<<"PATTERN "<<i;for(int x:s)cout<<' '<<x;for(auto &v:u)for(int x:v)cout<<' '<<x;cout<<'\n';}}
 }
 i++;if(i%100==0)cerr<<"at "<<i<<" tested "<<tested<<" survive "<<surv<<'\n';}cerr<<"FINAL "<<tested<<' '<<surv<<'\n';}
