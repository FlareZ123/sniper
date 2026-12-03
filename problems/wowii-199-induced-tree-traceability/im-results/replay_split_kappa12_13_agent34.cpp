// Exact integer replay for all-order split traceability at k=12,13.
// Compile in same directory as the k=10,11 replay:
// g++ -O3 -std=c++17 replay_split_kappa12_13_agent34.cpp -o replay && ./replay
// Optional argument 12 or 13 selects one connectivity.
#define main prior_replay_main
#include "replay_split_kappa10_11_agent34.cpp"
#undef main
int bmin(int k,int R,int p){return max({0,R-k+p,1-p});}
// All profiles considered have R>=k, q<k and hence A full, and every original row meets A.
vector<int> hall_caps(int k,int m,int R,int G,const vector<int>& co){int q=m-R,h=k/2;vector<int> ps;for(int p=0;p<=h;p++)for(int j=0;j<co[p]-(p==0);j++)ps.push_back(p);sort(ps.begin(),ps.end());int o=q,b=0;for(int j=0;j<G-1;j++){o+=q-ps[ps.size()-1-j];b+=ps[j];}auto O=tails(q,G,o),B=tails(R,G,b),T=tails(m,G,G*q);O[1]=q;int smax=min(m-G-2,m-k-2);vector<int>cap(h+1,-1);for(int p=0;p<=h;p++)if(co[p]-(p==0)>0)for(int r=min(R,smax);r>=p+bmin(k,R,p);r--){bool pass=false;for(int s=r;s<=smax;s++){int j=m-k-s;if(j>=1&&j<=G&&(max(p,O[j])+max(r-p,B[j])>s||T[j]>s))continue;int t=m-s,delta=t-1-k;if(t*max(0,G-delta)>G*min({R,k,(k+R-r)/2}))continue;pass=true;break;}if(pass){cap[p]=r;break;}}
 return cap;
}
// Feasibility of a weighted relaxation of base/X incidence counts, at fixed G,a and
// highest-p row D missing X. A distinguished maximum row A contributes x and R.
// This DP does not assert realizability, only reject if upper bound below demand.
bool hall_possible(int k,int R,int c,int x,int a,int G,int P,const vector<int>&co,const vector<int>&cap,int wx,int wb){
 int h=k/2,needG=G-1,needa=a-1,Dbase=bmin(k,R,P);if(Dbase>R-x)return false;
 const int INF=-1000000;vector<int> dp((needG+1)*(needa+1),INF),next(dp);dp[0]=0;int sz=needa+1;
 for(int p=0;p<=h;p++)for(int i=0;i<co[p]-(p==0);i++){
  fill(next.begin(),next.end(),INF);int val[2][2];for(int f=0;f<=1;f++)for(int hit=0;hit<=1;hit++){
   int r=f?R:cap[p],B=r-p,Z=0;
   if(B<bmin(k,R,p)){val[f][hit]=INF;continue;}
   if(hit){int diff=abs(p-P);Z=min({x,B,k-diff,(k-diff+B-Dbase)/2});if(Z<1){val[f][hit]=INF;continue;}B=min(B,R-x+Z);if(B<bmin(k,R,p)){val[f][hit]=INF;continue;}val[f][hit]=wx*Z+wb*B;
   }else{if(p>P){val[f][hit]=INF;continue;}B=min(B,R-x);val[f][hit]=B>=bmin(k,R,p)?wb*B:INF;}
  }
  for(int g=0;g<=needG;g++)for(int a0=0;a0<=needa;a0++)if(dp[g*sz+a0]>INF/2)for(int f=0;f<=1&&g+f<=needG;f++)for(int hit=0;hit<=1&&a0+hit<=needa;hit++)if(val[f][hit]>INF/2){int&v=next[(g+f)*sz+a0+hit];v=max(v,dp[g*sz+a0]+val[f][hit]);}dp.swap(next);
 }
 return dp[needG*sz+needa]>=wx*(k-1)*x+wb*(k-1)*R;
}
// Simpler profile upper bound for existence of G full rows, ignoring X.
bool feasibleG(int k,int m,int R,int c,int G,const vector<int>&co,const vector<int>&cap){int h=k/2,B=R,extra=G-1;vector<int>gains;for(int p=0;p<=h;p++)for(int j=0;j<co[p]-(p==0);j++)if(cap[p]<p+bmin(k,R,p)){extra--;B+=R-p;}else{B+=cap[p]-p;gains.push_back(R-cap[p]);}if(extra<0||extra>int(gains.size()))return false;sort(gains.rbegin(),gains.rend());for(int j=0;j<extra;j++)B+=gains[j];return B>=k*R;}
bool hall_check(int k,int m,int R,int c,const vector<int>&co,vector<array<int,4>>&bad){int h=k/2,q=m-R;assert(R>=k&&q<k);bool good=true;for(int G=1;G<=m-3;G++){auto cap=hall_caps(k,m,R,G,co);if(!feasibleG(k,m,R,c,G,co,cap))continue;for(int x=1;x<=R;x++){
 int l=k;if(x>k-h){int D=h*(c-1)-k*q;if(x>k||(x==R&&x==k))l=c;else l=max(k,c-D/(x-k+h));}
 if(c<max(2*x,3*x-9)){bad.push_back({G,x,c,-1});good=false;}int maxP=min(h,k-x);if(maxP<0)continue;int missmax=0;for(int p=0;p<=maxP;p++)missmax+=co[p]-(p==0);l=max(l,c-missmax);
 for(int a=l;a<max(2*x,3*x-9)&&a<c;a++){int b=c-a;for(int P=0;P<=maxP;P++){if(co[P]-(P==0)<=0)continue;int n=0;for(int p=0;p<=P;p++)n+=co[p]-(p==0);if(n<b)continue; // actual highest missing p is >= P lower bound determined by b, choose all candidates
  bool poss=true;for(auto w:{array<int,2>{1,0},array<int,2>{1,1},array<int,2>{1,2},array<int,2>{2,1},array<int,2>{1,4}}){if(!hall_possible(k,R,c,x,a,G,P,co,cap,w[0],w[1])){poss=false;break;}}
  if(poss){bad.push_back({G,x,a,P});good=false;}
 }
 }
 }}return good;}

void run_new(int k){
 int h=k/2;long long good=0,bad=0,cert=0;vector<Key> large;map<tuple<int,int,int>,long long>bd;
 for(int R=1;R<=k+1;R++)if(3*R>2*k)for(int m=(4*k+2)/3+1;m<=(2*k*R-5*h)/(2*k-3*h);m++){
  int q=m-R;if(q<0)continue;
  for(int c=m+1;c<=(3*m-3)/2;c++){
   if(c*R<k*m||h*(c-1)<k*q)continue;
   if(q>=k){
    for(int x=1;x<=R;x++)for(int a=lower(k,m,R,c,x);a<=min(c,max(2*x,3*x-9)-1);a++){
     Key z{m,R,c,x,a};if(obstruction(k,z))cert++;else large.push_back(z);
    }continue;
   }
   bool pass5=true,pass9=true;for(int x=1;x<=R;x++){int a=lower(k,m,R,c,x);pass5&=a>=3*x-5;pass9&=a>=max(2*x,3*x-9);}if(pass5||pass9)continue;
   vector<int>co(h+1);int H=min(h,q);
   auto rec=[&](auto&&self,int p,int rem,int inc)->void{
    if(p==H){
     co[p]=rem;if(inc+p*rem<k*q)return;co[0]++;
     if(closure(k,m,R,c,co))good++;
     else{
      bad++;bd[{m,R,c}]++;
      assert(R>=k&&q<k);vector<array<int,4>>fail;
      assert(hall_check(k,m,R,c,co,fail));assert(fail.empty());
     }co[0]--;return;
    }
    for(int n=0;n<=rem;n++){if(inc+p*n+H*(rem-n)<k*q)break;co[p]=n;self(self,p+1,rem-n,inc+p*n);}
   };rec(rec,0,c-1,0);
  }
 }
 for(auto [m,R,c,x,a]:large){
  bool ok=false;
  if(k==12){
   ok|=m==24&&R==12&&(c==25||c==26)&&x==R&&a==c;
   ok|=m==25&&R==13&&c>=26&&c<=29;
   ok|=m==25&&R==13&&c>=30&&c<=36&&x==12&&(a==25||a==26)&&a<c;
   ok|=m==25&&R==13&&(c==35||c==36)&&x==11&&a==23;
   ok|=m==26&&R==13&&c>=27&&c<=29&&x==R&&a==c;
   ok|=m==27&&R==13&&c==29&&x==R&&a==c;
  }else if(k==13){
   ok|=m==27&&R==14&&c>=30&&c<=32&&x==R&&a==c;
   ok|=m==28&&R==14&&c==32&&x==R&&a==c;
  }assert(ok);
 }
 if(k==12){assert(cert==375&&large.size()==34&&good==15940603&&bad==301);assert((bd==map<tuple<int,int,int>,long long>{{{23,12,33},8},{{23,13,31},5},{{23,13,32},39},{{23,13,33},147},{{24,13,33},8},{{24,13,34},94}}));}
 else{assert(cert==440&&large.size()==4&&good==17796420&&bad==4958);assert((bd==map<tuple<int,int,int>,long long>{{{24,14,34},12},{{25,13,33},12},{{25,13,34},83},{{25,13,35},324},{{25,13,36},933},{{25,14,36},17},{{26,14,33},12},{{26,14,34},83},{{26,14,35},324},{{26,14,36},933},{{26,14,37},2225}}));}
 cout<<"k="<<k<<" strict integer certificates="<<cert<<" large analytic exceptions="<<large.size()<<" small profiles eliminated="<<good<<" Hall-profile certificates="<<bad<<" PASS"<<endl;
}
int main(int argc,char**argv){if(argc==1){run_new(12);run_new(13);}else{for(int j=1;j<argc;j++){int k=atoi(argv[j]);assert(k==12||k==13);run_new(k);}}}
