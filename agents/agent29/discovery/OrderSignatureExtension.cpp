// Exact search for duplicate odd-row order signatures in source blocks n=20163..20200.
#include <bits/stdc++.h>
using namespace std;
using u64=uint64_t;
u64 modpow2(u64 e,u64 p){u64 r=1,a=2;while(e){if(e&1)r=(__uint128_t)r*a%p;a=(__uint128_t)a*a%p;e>>=1;}return r;}
int main(){
 const u64 LIMIT=5000000000ULL, KNOWN_LAST_PRIME=4294586651ULL;
 const u64 FIRST_INDEX=203263202ULL, LAST_INDEX=204030098ULL;
 const int SEG=1<<20;
 vector<int>base;vector<bool>mark(70712,false);
 for(int i=2;i<(int)mark.size();i++)if(!mark[i]){base.push_back(i);if((long long)i*i<(long long)mark.size())for(int j=i*i;j<(int)mark.size();j+=i)mark[j]=true;}
 struct Target{int n;u64 lo,hi;vector<u64>p;};vector<Target>T;
 for(int n=20163;n<=20200;n++){u64 lo=(u64)n*(n-1)/2-1,hi=lo+n-1;T.push_back({n,lo,hi,{}});}
 u64 idx=203263201ULL;size_t ti=0;vector<u64>selected;selected.reserve(LAST_INDEX-FIRST_INDEX+1);
 for(u64 low=KNOWN_LAST_PRIME+2;low<=LIMIT&&idx<LAST_INDEX;){
  u64 high=min<u64>(LIMIT,low+2ULL*(SEG-1));if((high&1)==0)--high;
  size_t len=(high-low)/2+1;vector<uint8_t>ok(len,1);
  for(int q:base){if((u64)q*q>high)break;if(q==2)continue;
   u64 first=max<u64>((u64)q*q,((low+q-1)/q)*q);if((first&1)==0)first+=q;
   for(u64 x=first;x<=high;x+=2ULL*q)ok[(x-low)/2]=0;
  }
  for(size_t k=0;k<len;k++)if(ok[k]){
   u64 p=low+2ULL*k;++idx;
   while(ti<T.size()&&T[ti].hi<idx)++ti;
   if(ti<T.size()&&idx>=T[ti].lo&&idx<=T[ti].hi){T[ti].p.push_back(p);selected.push_back(p);}
   if(idx>=LAST_INDEX)break;
  }
  if(idx>=LAST_INDEX)break;low=high+2;
 }
 if(selected.size()!=LAST_INDEX-FIRST_INDEX+1){cerr<<"INCOMPLETE primes="<<selected.size()<<" expected="<<(LAST_INDEX-FIRST_INDEX+1)<<" index="<<idx<<"\n";return 2;}
 cout<<"PRIME_INTERVAL first="<<selected.front()<<" last="<<selected.back()<<" count="<<selected.size()<<" global_indices="<<FIRST_INDEX<<".."<<LAST_INDEX<<"\n";
 u64 total=0,totalLow=0,duplicates=0;bool found=false;
 for(auto&t:T){
  int n=t.n;if((int)t.p.size()!=n){cout<<"INCOMPLETE_BLOCK n="<<n<<" got="<<t.p.size()<<"\n";return 2;}
  vector<u64>rem(n),D(n);u64 L=t.p.front(),U=t.p.back(),x0=L-1,x1=U-1;
  vector<int>at(x1-x0+1,-1);
  for(int i=0;i<n;i++){u64 x=t.p[i]-1;at[x-x0]=i;rem[i]=D[i]=x;}
  for(int i=0;i<n;i++){while(rem[i]%2==0)rem[i]/=2;while(D[i]%2==0&&modpow2(D[i]/2,t.p[i])==1)D[i]/=2;}
  for(int q:base){if(q==2)continue;if((u64)q*q>x1)break;u64 step=2ULL*q,m=((x0+step-1)/step)*step;
   for(;m<=x1;m+=step){int i=at[m-x0];if(i<0||rem[i]%q)continue;while(rem[i]%q==0)rem[i]/=q;while(D[i]%q==0&&modpow2(D[i]/q,t.p[i])==1)D[i]/=q;}
  }
  for(int i=0;i<n;i++)if(rem[i]>1){u64 q=rem[i];while(D[i]%q==0&&modpow2(D[i]/q,t.p[i])==1)D[i]/=q;}
  map<u64,vector<int>>sig;u64 W=U-L;int low=0;
  for(int i=0;i<n;i++){u64 q=D[i]%2?2*D[i]:D[i];sig[q].push_back(i);if(q<=W)low++;}
  int dupBlock=0;for(auto&[q,v]:sig)if(v.size()>1){dupBlock++;duplicates++;if(!found){found=true;cout<<"COLLISION n="<<n<<" signature="<<q<<" positions=";for(int i:v)cout<<i<<":"<<t.p[i]<<":ord"<<D[i]<<",";cout<<"\n";}}
  total+=n;totalLow+=low;
  cout<<"BLOCK n="<<n<<" first="<<L<<" last="<<U<<" low_signature_columns="<<low<<" duplicate_signature_groups="<<dupBlock<<"\n";
 }
 cout<<"SUMMARY blocks=20163..20200 rows="<<total<<" low_signature_columns="<<totalLow<<" duplicate_groups="<<duplicates<<" any_collision="<<found<<"\n";
}
