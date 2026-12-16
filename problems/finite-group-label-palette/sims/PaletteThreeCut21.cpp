#include <algorithm>
#include <string>
#include <cassert>
#include <iostream>
#include <vector>
using namespace std;
struct Pat {const char* name; vector<int> side; vector<pair<int,int>> edges; vector<int> comp;};
vector<Pat> pats={
 {"edge",{0,1},{{0,1}},{0,0}},
 {"2matching",{0,1,0,1},{{0,1},{2,3}},{0,0,1,1}},
 {"2star",{0,1,1},{{0,1},{0,2}},{0,0,0}},
 {"3matching",{0,1,0,1,0,1},{{0,1},{2,3},{4,5}},{0,0,1,1,2,2}},
 {"2star+edge",{0,1,1,0,1},{{0,1},{0,2},{3,4}},{0,0,0,1,1}},
 {"3star",{0,1,1,1},{{0,1},{0,2},{0,3}},{0,0,0,0}},
 {"3path",{0,1,0,1},{{0,1},{1,2},{2,3}},{0,0,0,0}}
};
// Return whether a negative deficit survives necessary conditions on root-containing
// complement components.  All variables are exact integers; omitted constraints
// only enlarge the search space.
bool mixed_possible(int C,int egc,int z,int za,int zb,int la,int lb,int ea,int eb,int mixmax,int minsize){
 // la,lb: lower bounds on stubs entering components with a root on indicated
 // shore, before subtracting twice actual within-shore credited edges.
 for(int ga=0;ga<=ea;ga++)for(int gb=0;gb<=eb;gb++){
  int credit=egc+ga+gb,budget=-4-C-2*credit;
  if(budget<0)continue;
  int A=max(0,la-2*ga),B=max(0,lb-2*gb);
  for(int d=max(3,A+B);d<=3*budget;d++)if(d%2==z%2){
   int need=(d-budget+1)/2;
   for(int m=0;m<=mixmax;m++)for(int a=0;a<=d/3;a++)for(int b=0;b<=d/3;b++){
    if(a+b+m<max(1,need)||3*(a+b+m)>d)continue;
    if(za<minsize&&a+m==0)continue;
    if(zb<minsize&&b+m==0)continue;
    int al=(za>0||a>=2||m>0)?4:3;
    int minA=a*al,minB=3*b,minM=3*m;
    if(minA+minB+minM>d)continue;
    if(A>0&&a+m==0)continue;
    if(B>0&&b+m==0)continue;
    if(d-minB<A||d-minA<B)continue;
    if(m==0){
     bool ok=false;
     for(int da=max(A,minA);da<=d-max(B,minB);da++){
      if((!a&&da!=0)||(!b&&d-da!=0))continue;
      if(da%2==(1^(za&1))&&(d-da)%2==(1^(zb&1))){ok=true;break;}
     }
     if(!ok)continue;
    }
    return true;
   }
  }
 }
 return false;
}

// all pins may be absent, adverse, or nonadverse. Bound every possible free-root profile.
bool safe(const Pat &p,int a,int chi,int h,int lam){
 int n=p.side.size(),P=1<<n, gamma=(max(h,lam)|1)-2;
 for(int mask=1;mask<P;mask++){
  // Only test profiles with possible negative correction.
  int low=-__builtin_popcount((unsigned)mask)-2*__builtin_popcount((unsigned)(mask&a));
  if(low>-4)continue;
  for(int non=mask;;non=(non-1)&mask){
   int C0=low+2*__builtin_popcount((unsigned)non)+4*__builtin_popcount((unsigned)(non&a));
   if(C0<=-4){
    int x[2][2]={{0,0},{0,0}},c=chi^non,egc=0;
    for(int v=0;v<n;v++)if(mask>>v&1)x[p.side[v]][c>>v&1]++;
    for(auto [u,v]:p.edges)if((mask>>u&1)&&(mask>>v&1)){
     if(!(((c>>u)^(c>>v))&1))egc++;
    }
    for(int F=0;C0+gamma*F<=-4;F++){
     int z=__builtin_popcount((unsigned)mask)+F,C=C0+gamma*F;
     // A cut of <=lam comparisons with min degree h>lam implies both shores >=h+1.
     for(int f00=0;f00<=F;f00++)for(int f01=0;f01<=F-f00;f01++)for(int f10=0;f10<=F-f00-f01;f10++){
      int f11=F-f00-f01-f10;
      assert(z<2*((h+1)|1)); // full deletion cannot occur
       int ns[2]={x[0][0]+x[0][1]+f00+f01,x[1][0]+x[1][1]+f10+f11};
       int cs[2]={0,0},xs[2]={0,0},touch=0;
       for(auto [u,v]:p.edges){
        bool mu=mask>>u&1,mv=mask>>v&1;
        if(mu||mv)touch++;
        if(mu)cs[p.side[u]]++; if(mv)cs[p.side[v]]++;
        if(mu&&!mv)xs[p.side[u]]++; if(mv&&!mu)xs[p.side[v]]++;
       }
       int be[2]={(x[0][0]+f00)*(x[0][1]+f01),(x[1][0]+f10)*(x[1][1]+f11)};
       int ge[2]={ns[0]*(ns[0]-1)/2-be[0],ns[1]*(ns[1]-1)/2-be[1]};
       int la=h*ns[0]-cs[0]+xs[1]-2*be[0],ll=h*ns[1]-cs[1]+xs[0]-2*be[1];
       if(mixed_possible(C,egc,z,ns[0],ns[1],la,ll,ge[0],ge[1],3-touch,(h+1)|1))return false;

     }
    }
   }
   if(!non)break;
  }
 }
 return true;
}
// Matching-cut contraction. w_i is |spin pin| (0,2,4). q_i is
// adverse transformed side at its A endpoint; B endpoint has opposite side.
bool safe_contract(int k,int h,const vector<int>&w,int q){
 int P=1<<k,gamma=(h|1)-2;
 for(int mask=1;mask<P;mask++){
  int p=__builtin_popcount((unsigned)mask);
  for(int non=mask;;non=(non-1)&mask){
   int C0=0; for(int i=0;i<k;i++)if(mask>>i&1)C0+=(non>>i&1)?w[i]:-w[i];
   int n0=__builtin_popcount((unsigned)(mask&~(q^non))),n1=p-n0;
   for(int F=0;C0+gamma*F<=-4;F++){
    int z=2*p+F,C=C0+gamma*F;
    for(int f00=0;f00<=F;f00++)for(int f01=0;f01<=F-f00;f01++)for(int f10=0;f10<=F-f00-f01;f10++){
     int f11=F-f00-f01-f10;
     int za=p+f00+f01,zb=p+f10+f11;
     int ea=(n0+f00)*(n1+f01),eb=(n1+f10)*(n0+f11);
     int la=h*za-p-2*ea,lb=h*zb-p-2*eb;
     int ga=za*(za-1)/2-ea,gb=zb*(zb-1)/2-eb;
     if(mixed_possible(C,0,z,za,zb,la,lb,ga,gb,3-p,(h+1)|1))return false;
     assert(z<2*((h+1)|1));
    }
   }
   if(!non)break;
  }
 }
 return true;
}
void contract_test(){
 for(int k:{3}){
  int tot=0,bad=0;
  for(int m=0;m<(k==1?3:k==2?9:27);m++){
   vector<int>w(k);int t=m;for(int i=0;i<k;i++){w[i]=2*(t%3);t/=3;}
   for(int q=0;q<1<<k;q++){
    int variable=0;for(int i=0;i<k;i++)if(w[i]==4)variable|=1<<i;
    if(q&variable)continue;
    tot++;bool ok=false;
    for(int f=variable;;f=(f-1)&variable){if(safe_contract(k,4,w,q^f)){ok=true;break;}if(!f)break;}
    if(!ok){bad++;cout<<"contract residual k="<<k<<" w=";for(int a:w)cout<<a<<",";cout<<" q="<<q<<endl;}
   }
  }
  assert(bad==0 && tot==125);
  cout<<"contract k="<<k<<" "<<bad<<"/"<<tot<<" unresolved"<<endl;
 }
}

int main(){
 contract_test();
 for(int h:{7,6,5,4})for(auto pp:pats)for(int sw=0;sw<2;sw++){
  auto p=pp; if(sw)for(auto &s:p.side)s^=1;
  int n=p.side.size(),P=1<<n,k=*max_element(p.comp.begin(),p.comp.end())+1;
  vector<int> phases; for(int j=0;j<(1<<k);j++){
   int mask=0; for(int v=0;v<n;v++)if(j>>p.comp[v]&1)mask|=1<<v;
   phases.push_back(mask);
  }
  int fixed=0; for(int j=0;j<k;j++)for(int v=0;v<n;v++)if(p.comp[v]==j){fixed|=1<<v;break;}
  int bad=0,total=0; vector<pair<int,int>> residual;
  for(int a=0;a<P;a++)if(!(a&fixed))for(int chi=0;chi<P;chi++)if(!(chi&1)){
   total++; bool ok=false;
   for(int f:phases){int A=a^f; bool minimal=true; for(int j=0;j<k;j++){int nn=0,hh=0;for(int v=0;v<n;v++)if(p.comp[v]==j){nn++;hh+=A>>v&1;}if(2*hh>nn)minimal=false;} if(minimal && safe(p,A,chi^f,h,3)){ok=true;break;}}
   if(!ok){bad++;residual.emplace_back(a,chi);}
  }
  assert(bad==((h==4&&string(p.name)=="3matching")?3:0));
  cout<<"h="<<h<<" "<<p.name<<" sw="<<sw<<" "<<bad<<"/"<<total<<" unresolved";
  for(int i=0;i<min(16,(int)residual.size());i++)cout<<" ("<<residual[i].first<<","<<residual[i].second<<")";
  cout<<endl;
 }
}
