// Independent exact integer replay of generated cuts; no LP or floating point.
// Compile without NDEBUG. Run: ./verify cuts.txt
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <limits>
#include <sstream>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std; using ll=long long;
const vector<ll> F={1,-1,1,-1,0,0,-1,1,-1,1,-1,1,-1,1,-1,0,0,-1,1,-1,1};
struct Cut{vector<ll> a;ll b;};
int main(int argc,char**argv){
 assert(argc==2);ifstream in(argv[1]);assert(in);vector<vector<Cut>> cuts(61);string line;int rows=0;ll maxnorm=0,maxB=0;
 // The antiperiod-10 upper witness and all shifted congruences.
 vector<ll> u={4,15,10,7,13,14,14,13,7,10};for(int i=0;i<10;i++)u.push_back(19-u[i]);
 ll sep=19;for(int i=0;i<20;i++){ll s=0;for(int j=0;j<=20;j++)s+=F[j]*u[(i+j)%20];assert(s%19==0);sep=min(sep,min(u[i],19-u[i]));}assert(sep==4);
 while(getline(in,line)){if(line.empty())continue;istringstream s(line);int n;assert(bool(s>>n)&&1<=n&&n<=60);vector<ll>a(n),v(n+20);ll l1=0;for(int i=0;i<n;i++){assert(bool(s>>a[i])&&a[i]>=-1000000000LL&&a[i]<=1000000000LL);l1+=abs(a[i]);for(int j=0;j<=20;j++)v[i+j]+=a[i]*F[j];}ll extra;assert(!(s>>extra));assert(l1>0&&l1<=60000000000LL);ll b=0;for(ll x:v)b+=abs(x);assert(b>0&&b<=17*l1&&14*l1<=numeric_limits<ll>::max());cuts[n].push_back({a,b});maxnorm=max(maxnorm,l1);maxB=max(maxB,b);rows++;}
 assert(rows==17296);unordered_set<string> old={""};ll margin=0;
 for(int n=1;n<=60;n++){
  unordered_set<string> next;ll candidates=0;
  for(const auto&w:old)for(char c='0';c<='7';c++){
   string z=w+c;if(n>1&&!old.count(z.substr(1)))continue;candidates++;
   array<ll,60> v;for(int i=0;i<n;i++)v[i]=2*(z[i]-'0')-7;
   bool ok=true;for(const auto&[a,b]:cuts[n]){ll x=0,y=0;for(int i=0;i<n;i++){x+=a[i]*v[i];y+=a[i]*v[n-1-i];}if(2*max(abs(x),abs(y))>b){ok=false;break;}}
   if(ok)next.insert(move(z));
  }
  auto pre=next.size();int rounds=0;
  if(n>1)while(!next.empty()){
   unordered_set<string> p,s;for(const auto&w:next){p.insert(w.substr(0,n-1));s.insert(w.substr(1));}
   unordered_set<string> keep;for(const auto&w:next)if(s.count(w.substr(0,n-1))&&p.count(w.substr(1)))keep.insert(w);
   if(keep.size()==next.size())break;next=move(keep);rounds++;
  }
  margin+=rounds;old=move(next);cout<<n<<" "<<candidates<<" "<<pre<<" "<<old.size()<<" "<<cuts[n].size()<<" "<<rounds<<" "<<margin<<endl;
 }
 assert(old.empty()&&maxnorm==1958774&&maxB==1070056&&margin==1220);
 cout<<"EXACT PASS rows "<<rows<<" max cut l1 "<<maxnorm<<" max convolution norm "<<maxB<<" margin "<<margin<<" finite direction count "<<60+2*margin+20<<endl;
}
