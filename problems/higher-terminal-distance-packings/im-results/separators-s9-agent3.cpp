// Exact finite metric/weight verifier for the sharp separator bound for s<=9.
// Build: g++ -std=c++17 -O3 separators-s9-agent3.cpp -o check
// Run: for S in 4 5 6 7 8 9; do for D in $(seq $((S/2+1)) $((S-1))); do ./check "$D" "$S" || exit; done; done
#include <bits/stdc++.h>
using namespace std;
using I=long long;
const int N=128;
int d[N][N], z[N][N], D,S;
I nodes=0, counts[N], fcounts[N], weights=0, fail=0, nfreechecks=0;
int maxp=0;vector<pair<int,int>> types;
bool strict(int a,int b,int c){return a+b>c&&a+c>b&&b+c>a;}
bool valid(int a,int b,int c){return a+b>=c&&a+c>=b&&b+c>=a&&a+b+c<=2*S+1&&(!strict(a,b,c)||min({a,b,c})>=2);}
I M(I r){return (r/2)*((r+1)/2);}
struct WeightCheck{
 int p,a[N]; vector<array<int,3>> triples; vector<int> freev, active;
 vector<pair<int,int>> partners[N]; int cap[N][N];
 explicit WeightCheck(int p_):p(p_){
  for(int i=0;i<p;i++)for(int j=i+1;j<p;j++)cap[i][j]=d[i][j]-1-z[i][j];
  for(int i=0;i<p;i++)for(int j=i+1;j<p;j++)for(int k=j+1;k<p;k++)if(strict(d[i][j],d[i][k],d[j][k])){
    triples.push_back({i,j,k});partners[i].push_back({j,k});partners[j].push_back({i,k});partners[k].push_back({i,j});
  }
  for(int i=0;i<p;i++)if(partners[i].empty())freev.push_back(i);else active.push_back(i);
  // Visit tightest variables first.
  auto initialMax=[&](int i){int m=D;for(auto [j,k]:partners[i])m=min(m,cap[j][k]);return m;};
  sort(active.begin(),active.end(),[&](int i,int j){return initialMax(i)<initialMax(j);});
 }
 void report(I r,I F){
  if(F<=S*M(r))return;
  if(++fail<=10){cerr<<"FAIL D="<<D<<" S="<<S<<" p="<<p<<" r="<<r<<" F="<<F<<" limit="<<S*M(r)<<"\n";
  for(int i=0;i<p;i++){for(int j=0;j<p;j++)cerr<<d[i][j]<<' ';cerr<<" weight "<<a[i]<<"\n";}cerr<<flush;}
 }
 void checkfree(I b,I F){
  ++weights;
  if(freev.empty()){report(b,F);return;}
  vector<I>L;for(int u:freev){I x=0;for(int i:active)x+=I(d[u][i])*a[i];L.push_back(x);}
  ++nfreechecks;
  // Strict-containing reduced metrics generated in these cases have at most 2 free variables.
  if(freev.size()>2){cerr<<"UNSUPPORTED free="<<freev.size()<<"\n";exit(4);}
  if(freev.size()==1){
   I q=(2*L[0]-S*b)/S; // nearest continuous minimizer; C++ truncation error <1.
   // Separate even and odd r: the correction to the squared expression is constant on either parity.
   for(I x=max<I>(1,q-3);x<=max<I>(2,q+3);x++){
    a[freev[0]]=x;report(b+x,F+L[0]*x);
   }
   return;
  }
  I e=d[freev[0]][freev[1]],lmax=max(L[0],L[1]);
  // For t=x+y, 4F_total<=4F+4lmax*t+e*t^2.
  // The target exceeds this bound once a quadratic and its derivative are nonnegative.
  for(I t=2;;t++){
   I v=(S-e)*t*t+(2*S*b-4*lmax)*t+S*b*b-S-4*F;
   I deriv=2*(S-e)*t+2*S*b-4*lmax;
   if(v>=0&&deriv>=0)break;
   I x0=(e*t+L[0]-L[1])/(2*e);
   // At fixed t, the objective is a concave quadratic in x; floor/ceil of maximizer, clipped.
   for(I x: {max<I>(1,min<I>(t-1,x0)),max<I>(1,min<I>(t-1,x0+1))}){
    I y=t-x;a[freev[0]]=x;a[freev[1]]=y;report(b+t,F+L[0]*x+L[1]*y+e*x*y);
   }
  }
 }
 void enumerate(int n,I r,I F){
  if(n==(int)active.size()){checkfree(r,F);return;}
  int i=active[n],h=D-1;
  for(auto [j,k]:partners[i])h=min(h,cap[j][k]);
  // Recompute incremental coefficient using already assigned vertices only.
  I coeff=0;for(int v=0;v<n;v++){int j=active[v];coeff+=I(d[i][j])*a[j];}
  // a[j]=0 for as-yet unassigned; strict triples have no free vertices.
  for(auto [j,k]:partners[i])coeff-=I(a[j])*a[k];
  for(int b=0;b<=h;b++){
   a[i]=b+1;for(auto [j,k]:partners[i])cap[j][k]-=b;
   enumerate(n+1,r+b+1,F+coeff*(b+1));
   for(auto [j,k]:partners[i])cap[j][k]+=b;
  }
  a[i]=0;
 }
 void run(){if(triples.empty())return; fcounts[freev.size()]++;fill(a,a+p,0);enumerate(0,0,0);}
};
void visit(int p,int start);
void assign(int p,int i,int nexttype){
 if(i==p){++counts[p+1];visit(p+1,nexttype);return;}
 for(int x=1;x<=D;x++){
  bool ok=true;int cnt=0;vector<int> st;
  for(int j=0;j<i;j++){
   int a=d[j][i], b=d[j][p];
   if(!valid(a,b,x)){ok=false;break;}
   if(strict(a,b,x)){
    if(z[j][i]+1>=a||z[j][p]+1>=b||++cnt>=x){ok=false;break;}
    st.push_back(j);
   }
  }
  if(!ok)continue;
  d[i][p]=d[p][i]=x;z[i][p]=z[p][i]=cnt;
  for(int j:st){z[j][i]++;z[i][j]++;z[j][p]++;z[p][j]++;}
  assign(p,i+1,nexttype);
  for(int j:st){z[j][i]--;z[i][j]--;z[j][p]--;z[p][j]--;}
 }
}
void visit(int p,int start){
 if(p>maxp){maxp=p;cerr<<"maxp "<<p<<" at "<<nodes<<endl;}
 if(++nodes%10000000==0)cerr<<"nodes "<<nodes<<" weights "<<weights<<" fail "<<fail<<endl;
 if(p>=N-1)abort();
 WeightCheck(p).run();
 for(int t=start;t<(int)types.size();t++){
  auto [a,b]=types[t]; bool st=strict(D,a,b);
  if(st&&(z[0][1]+1>=D||a<=1||b<=1))continue;
  d[0][p]=d[p][0]=a; d[1][p]=d[p][1]=b; z[0][p]=z[p][0]=z[1][p]=z[p][1]=st;
  if(st){z[0][1]++;z[1][0]++;}
  assign(p,2,t);
  if(st){z[0][1]--;z[1][0]--;}
 }
}
int main(int argc,char**argv){
 if(argc!=3)return 5;
 D=atoi(argv[1]);S=atoi(argv[2]);
 if(D<1||D>=S||S<4||S>10)return 5;
 for(int a=1;a<=D;a++)for(int b=1;b<=D;b++)if(valid(D,a,b))types.push_back({a,b});
 d[0][1]=d[1][0]=D;visit(2,0);
 cout<<"D="<<D<<" S="<<S<<" nodes="<<nodes<<" maxp="<<maxp<<" weights="<<weights<<" freechecks="<<nfreechecks<<" fail="<<fail<<"\n";
 for(int i=3;i<=maxp;i++)cout<<i<<" "<<counts[i]<<"\n";
 for(int i=0;i<=maxp;i++)if(fcounts[i])cout<<"free "<<i<<" "<<fcounts[i]<<"\n";
 return fail?3:0;
}
