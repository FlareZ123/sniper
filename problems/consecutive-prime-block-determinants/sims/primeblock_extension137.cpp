// Independent exact continuation for MO 518397
// Compile: g++ -O3 -std=c++17 primeblock_extension137.cpp -o check137
// Run: ./check137 36006000000
#include <bits/stdc++.h>
using namespace std;using U=uint64_t;using W=__uint128_t;
U mpow(U a,U e,U m){U r=1;while(e){if(e&1)r=(W)r*a%m;a=(W)a*a%m;e>>=1;}return r;}
int main(int argc,char**argv){
 const U previous=35998867063ULL;
 U hi=argc>1?stoull(argv[1]):36006000000ULL;
 if(hi<=previous||hi>40000000000ULL)return 2;
 U lo=previous+1,root=sqrtl(hi)+2;
 vector<char> small(root+1,1);small[0]=small[1]=0;vector<int> base;
 for(U i=2;i<=root;i++)if(small[i]){base.push_back(i);if(i*i<=root)for(U j=i*i;j<=root;j+=i)small[j]=0;}
 vector<char> isp(hi-lo+1,1);
 for(U q:base){U j=max<U>(q*q,((lo+q-1)/q)*q);for(;j<=hi;j+=q)isp[j-lo]=0;}
 vector<U> primes;for(U k=0;k<isp.size();k++)if(isp[k])primes.push_back(lo+k);
 cerr<<"count="<<primes.size()<<" needed=55637\n";
 size_t pos=0;int block=55637;
 while(pos+block<=primes.size()){
   U p0=primes[pos],pN=primes[pos+block-1],span=pN-p0;
   vector<U> rem(block);vector<vector<U>> fac(block);
   for(int i=0;i<block;i++)rem[i]=primes[pos+i]-1;
   for(U q:base){
     if(q*q>pN-1)break;
     U j=((p0-1+q-1)/q)*q;
     for(;j<=pN-1;j+=q){
       U p=j+1;if(p<p0||p>pN)continue;
       auto it=lower_bound(primes.begin()+pos,primes.begin()+pos+block,p);
       if(it==primes.begin()+pos+block||*it!=p)continue;
       int i=it-(primes.begin()+pos);
       if(rem[i]%q==0){fac[i].push_back(q);do{rem[i]/=q;}while(rem[i]%q==0);}
     }
   }
   vector<pair<U,U>> active;
   for(int i=0;i<block;i++){
     U p=primes[pos+i];if(rem[i]>1)fac[i].push_back(rem[i]);
     U d=p-1;
     for(U q:fac[i])while(d%q==0&&mpow(2,d/q,p)==1)d/=q;
     assert(mpow(2,d,p)==1);
     for(U q:fac[i])if(d%q==0)assert(mpow(2,d/q,p)!=1);
     U h=(d%2)?2*d:d;if(h<=span)active.emplace_back(p,h);
   }
   int k=active.size();vector<vector<int>> adj(k);vector<int> indeg(k);int arcs=0;
   for(int i=0;i<k;i++)for(int j=0;j<k;j++)
     if(i!=j&&(active[i].first-1)%active[j].second==0){adj[i].push_back(j);++indeg[j];++arcs;}
   queue<int> q;for(int i=0;i<k;i++)if(!indeg[i])q.push(i);
   int peeled=0;while(!q.empty()){int i=q.front();q.pop();++peeled;for(int j:adj[i])if(!--indeg[j])q.push(j);}
   cout<<"block="<<block<<" first="<<p0<<" last="<<pN
       <<" span="<<span<<" active="<<k<<" induced_arcs="<<arcs
       <<" cyclic_vertices="<<k-peeled<<"\n";
   if(peeled!=k)return 3;pos+=block;++block;
 }
 cerr<<"last_complete="<<block-1<<" last_prime="<<primes[pos-1]
     <<" incomplete_count="<<primes.size()-pos<<"\n";
 return 0;
}
