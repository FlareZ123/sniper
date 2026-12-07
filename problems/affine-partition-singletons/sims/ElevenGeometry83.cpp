// Independent F11 seven-line arrangement classification.
// Direct point-incidence tables, a three-crossing midpoint rule, exhaustive
// unpruned normalized four-line additions, and direct triangle-image coverage.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
constexpr int p=11,N=132,P=121;
int mod(int x){ x%=p;return x<0?x+p:x; }
int inv(int x){x=mod(x);assert(x);for(int y=1;y<p;y++)if(mod(x*y)==1)return y;assert(false);return 0;}
struct Pt {int x,y;};
Pt pt(int i){return {i/p,i%p};}
int id(Pt a){return p*mod(a.x)+mod(a.y);}
Pt sub(Pt a,Pt b){return {mod(a.x-b.x),mod(a.y-b.y)};}
int det(Pt a,Pt b){return mod(a.x*b.y-a.y*b.x);}
int mid(int a,int b){auto x=pt(a),y=pt(b);return id({6*(x.x+y.x),6*(x.y+y.y)});}
array<array<int,p>,N> points;
int meet[N][N],through[P][P];
using A=array<int,7>;
const array<A,3> representatives={A{0,1,2,11,12,121,131},A{0,1,2,12,22,24,121},A{0,1,11,12,22,121,131}};
set<A> normalizedImages(const A& R){
 set<A> out;
 for(int i=0;i<7;i++)for(int j=i+1;j<7;j++)for(int k=j+1;k<7;k++){
  array<int,3> tri{meet[R[i]][R[j]],meet[R[j]][R[k]],meet[R[k]][R[i]]};
  if(tri[0]<0||tri[1]<0||tri[2]<0||tri[0]==tri[1]||tri[0]==tri[2]||tri[1]==tri[2])continue;
  sort(tri.begin(),tri.end());
  do {
   Pt O=pt(tri[0]),U=sub(pt(tri[1]),O),V=sub(pt(tri[2]),O);int d=inv(det(U,V));
   auto transform=[&](int a){Pt W=sub(pt(a),O);return id({d*det(W,V),d*det(U,W)});};
   A T;for(int z=0;z<7;z++){int a=transform(points[R[z]][0]),b=transform(points[R[z]][1]);T[z]=through[a][b];assert(T[z]>=0);}
   sort(T.begin(),T.end());assert(binary_search(T.begin(),T.end(),0)&&binary_search(T.begin(),T.end(),121)&&binary_search(T.begin(),T.end(),12));out.insert(T);
  }while(next_permutation(tri.begin(),tri.end()));
 }
 return out;
}
void initialize(){
 for(auto& row:through)fill(begin(row),end(row),-1);
 for(int l=0;l<N;l++){
  int n=0;for(int a=0;a<P;a++){auto [x,y]=pt(a);bool on=l<121?mod(x+(l/p)*y)==l%p:y==l-121;if(on)points[l][n++]=a;}assert(n==p);
  for(int a:points[l])for(int b:points[l])if(a!=b){assert(through[a][b]==-1);through[a][b]=l;}
 }
 for(int i=0;i<N;i++)for(int j=0;j<N;j++){
  if(i==j){meet[i][j]=-1;continue;}int cnt=0,ans=-1;
  for(int a:points[i])if(binary_search(points[j].begin(),points[j].end(),a)){cnt++;ans=a;}
  assert(cnt<=1);meet[i][j]=ans;
 }
}
struct Crossings {int n=0;array<int,6> site{},mult{};};
Crossings crossings(const A& a,int i,const array<bool,7>* keep=nullptr){
 Crossings r;
 for(int j=0;j<7;j++)if(i!=j&&(!keep||(*keep)[j])){int x=meet[a[i]][a[j]];if(x<0)continue;int k=0;while(k<r.n&&r.site[k]!=x)k++;if(k==r.n){r.site[r.n]=x;r.mult[r.n]=0;r.n++;}r.mult[k]++;}
 return r;
}
// All cases with 1 or 2 crossing sites may be retained.  For 3 sites,
// the Lean-checked table says 111 and 114 are unconstrained; 112/113
// require the distinguished higher multiplicity at the midpoint; 122/222
// require any midpoint; 123 requires the multiplicity-one site at midpoint.
bool thirdRule(const Crossings& c){
 if(c.n!=3)return true;
 array<int,3> m{c.mult[0],c.mult[1],c.mult[2]};sort(m.begin(),m.end());
 if(m==array<int,3>{1,1,1}||m==array<int,3>{1,1,4})return true;
 for(int i=0;i<3;i++)if(c.site[i]==mid(c.site[(i+1)%3],c.site[(i+2)%3])){
  if(m==array<int,3>{1,1,2}||m==array<int,3>{1,1,3}){if(c.mult[i]>1)return true;}
  else if(m==array<int,3>{1,2,2}||m==array<int,3>{2,2,2})return true;
  else if(m==array<int,3>{1,2,3}&&c.mult[i]==1)return true;
 }
 return false;
}
int main(){initialize();
 array<set<A>,3> cover;set<A> unionCover;
 for(int i=0;i<3;i++){
  cover[i]=normalizedImages(representatives[i]);for(const A& a:cover[i])assert(unionCover.insert(a).second);
  cout<<"representative "<<i+1<<" triangle-normalized images "<<cover[i].size()<<"\n";
 }
 vector<int> extras;for(int l=0;l<N;l++)if(l!=0&&l!=121&&l!=12)extras.push_back(l);assert(extras.size()==129);
 uint64_t all=0,goodcap=0,goodmeet=0,local=0;uint64_t cases[4][3]={};array<uint64_t,3> seen{};
 // Every four-subset is visited, independent of geometry, no monotone pruning.
 for(int i=0;i<126;i++)for(int j=i+1;j<127;j++)for(int k=j+1;k<128;k++)for(int l=k+1;l<129;l++){
  A a{0,121,12,extras[i],extras[j],extras[k],extras[l]};all++;
  array<Crossings,7> c;array<bool,7> bad;int g=0;bool valid=true;
  for(int t=0;t<7;t++){c[t]=crossings(a,t);if(c[t].n==0){valid=false;break;}bad[t]=c[t].n<=3;if(!bad[t])g++;if(g>3){valid=false;break;}}
  if(!valid)continue;
  goodcap++;
  for(int t=0;t<7;t++)if(!bad[t]&&crossings(a,t,&bad).n<4){valid=false;break;}
  if(!valid)continue;
  goodmeet++;
  for(int t=0;t<7;t++)if(bad[t]&&!thirdRule(c[t])){valid=false;break;}
  if(!valid)continue;
  local++;
  if(g==0){sort(a.begin(),a.end());int hits=0;for(int z=0;z<3;z++)if(cover[z].count(a)){hits++;seen[z]++;}assert(hits==1);cases[g][2]++;continue;}
  vector<int> B;for(int t=0;t<7;t++)if(bad[t])B.push_back(a[t]);assert(B.size()>=4);
  bool par=true;for(int b:B)if(b!=B[0]&&meet[b][B[0]]>=0)par=false;
  int center=meet[B[0]][B[1]];bool con=center>=0;
  for(size_t t=1;t<B.size();t++)if(meet[B[0]][B[t]]!=center)con=false;
  if(con)for(int t=0;t<7;t++)if(!bad[t]&&binary_search(points[a[t]].begin(),points[a[t]].end(),center))con=false;
  assert(par||con);assert(!con||g<=2);cases[g][par?0:1]++;
 }
 assert(all==uint64_t(129)*128*127*126/24);assert(seen[0]+seen[1]+seen[2]==unionCover.size());
 for(int z=0;z<3;z++)assert(seen[z]==cover[z].size());
 cout<<"all="<<all<<" goodcap="<<goodcap<<" goodmeet="<<goodmeet<<" local="<<local<<"\n";
 for(int g=0;g<4;g++)cout<<"g="<<g<<" parallel="<<cases[g][0]<<" concurrent="<<cases[g][1]<<" three-orbit="<<cases[g][2]<<"\n";
 cout<<"PASS independent geometry\n";
}
