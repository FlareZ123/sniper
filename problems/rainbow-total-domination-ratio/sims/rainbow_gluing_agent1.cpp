// Standalone exact verification of the support-identification obstruction.
#include <algorithm>
#include <cassert>
#include <iostream>
#include <vector>
#include <utility>
using namespace std;
constexpr int N=19, F=(1<<N)-1;
int pc(int s){return __builtin_popcount((unsigned)s);}
int ctz(int s){return __builtin_ctz((unsigned)s);}
const vector<vector<int>> allrows={
{8330,16522,8458,16650,32914,65682,33042,65810,131620,132132,264228,266276,131652,132164,264260,266308,16705,262433,65729,262305,8513,32961,131361,131233},
{8340,8386,8468,8513,8514,16532,16578,16660,16705,16706,32905,32908,33036,34826,34833,34834,36874,36881,36882,65673,65676,65804,66058,66065,66066,66570,66577,66578,131234,131361,131362,262306,262433,262434},
{32905,65673,33033,65801,66065,66577,34833,36881,131361,262433,16705,66058,66570,34826,36874,66066,66578,34834,36882,131234,262306,131362,262434,8386,16578,8514,16706,32908,65676,33036,65804,8340,16532,8468,16660,8516}};
const vector<vector<pair<int,int>>> balance={
{{174958,167},{176861,112},{183613,40},{185718,28},{187059,151},{223918,118},{228689,269},{251053,235},{308654,257},{315097,160},{316401,117},{324405,33},{340729,108},{347979,214},{350129,46},{371510,185},{439603,55},{470230,236},{480078,129}},
{{174969,27},{175918,409},{183734,304},{184142,236},{215759,493},{217846,280},{225974,68},{228521,880},{240369,559},{306422,355},{309193,576},{316727,728},{342993,341},{348990,594},{374094,389},{387881,273},{447190,621},{470361,600}}};
struct G{
 vector<int> rows,inc[N],closed,cs,cover,cost,maxint;
 G(const vector<int>&r):rows(r),closed(N),cs(F+1),cover(F+1,-1),cost(F+1),maxint(F+1){
  for(int i=0;i<N;i++)closed[i]=1<<i;
  for(int j:{1,2}){closed[0]|=1<<j;closed[j]|=1;}
  for(int i=3;i<N;i+=2){closed[i]|=1<<(i+1);closed[i+1]|=1<<i;}
  // color classes: star {0,1,2}, two pairs 3..6, three 7..12, three 13..18.
  vector<int> color={7,120,8064,516096};
  for(int r:rows){
   assert(r>0 && r<=F && pc(r)==4);
   for(int m:color)assert(pc(r&m)==1);
   for(int i=0;i<N;i++)if(r>>i&1)inc[i].push_back(r);
  }
  cover[0]=0;
 }
 int cv(int m){int &a=cover[m];if(a!=-1)return a;int i=ctz(m);a=100;for(int r:inc[i])a=min(a,1+cv(m&~r));return a;}
 bool support_only(int s){if(cs[s]!=F)return false;for(int r:rows)if(!(r&s))return false;return true;}
 void check(int j){
  int mn=100,ns=0,mx=0;
  for(int s=0;s<=F;s++){
   if(s)cs[s]=cs[s&(s-1)]|closed[ctz(s)];
   int k=pc(s),u=cs[s],num=0;
   for(int r:rows)if(!(r&s)){num++;u|=r;}
   cost[s]=k+num+cv(F^u);mn=min(mn,cost[s]);
   if(k==11&&support_only(s)){ns++;mx=max(mx,pc(s&417892));}
  }
  assert(mn==11);
  const int counts[]={1984,1344,1296};assert(ns==counts[j]);
  for(int i=0;i<N;i++)for(int s=0;s<=F;s++)if(!(s>>i&1))cost[s]=min(cost[s],cost[s|(1<<i)]);
  for(int s=0;s<=F;s++){
   assert(19*(cost[s]-pc(s))<=11*(19-pc(s)));
   if(cost[s]==11)maxint[s]=pc(s);
   else for(int t=s;t;t&=t-1)maxint[s]=max(maxint[s],maxint[s^(t&-t)]);
   assert(19*maxint[s]>=11*pc(s));
  }
  if(j<2){
   int Q=j==0?2660:7733, sum=0;
   vector<int> marg(N);
   for(auto [s,p]:balance[j]){
    assert(p>0&&s>=0&&s<=F&&pc(s)==11&&support_only(s));sum+=p;
    for(int i=0;i<N;i++)if(s>>i&1)marg[i]+=p;
   }
   assert(sum==Q);for(int m:marg)assert(19*m==11*Q);
  }else{assert(pc(417892)==7 && mx==4 && 19*mx<77);}
  cout<<"PASS rows="<<rows.size()<<" masks="<<F+1<<" support-only minima="<<ns<<"\n";
 }
};
int main(){for(int j=0;j<3;j++){G g(allrows[j]);g.check(j);}}
