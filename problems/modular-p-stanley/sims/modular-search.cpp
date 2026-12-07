// Exact bounded enumeration of non-power modular p-free sets. g++ -O3 -std=c++17 modular-search.cpp -o modular-search
#include<bits/stdc++.h>
using namespace std; using U=__uint128_t;
int p,N; vector<U>bad; vector<vector<U>>cov; long long calls=0,lim=1000000000; int best=0;
bool nonpower(int n){while(n%(p-1)==0)n/=p-1;return n!=1;}
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
bool dfs(U A,U B){
 if(++calls>lim)return false; bool change=1;
 while(change){change=0;for(U f:bad){if(f&B)continue;U t=f&~A;if(!t)return false;if(!(t&(t-1))){B|=t;change=1;}}
 for(int x=0;x<N;x++){U bit=U(1)<<x;if(A&bit)continue;bool done=0;int k=0;U last=0;for(U q:cov[x]){if(q&B)continue;if(!(q&~A)){done=1;break;}k++;last=q;}if(done)continue;if(!(B&bit)){k++;last=bit;}if(k==0)return false;if(k==1){A|=last;change=1;}}
 if(A&B)return false;}
 int bestx=-1,bestn=INT_MAX;vector<U>opts;
 for(int x=0;x<N;x++){U bit=U(1)<<x;if(A&bit)continue;bool done=0;vector<U>v;for(U q:cov[x]){if(q&B)continue;if(!(q&~A)){done=1;break;}v.push_back(q&~A);}if(done)continue;if(!(B&bit))v.push_back(bit);sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());if((int)v.size()<bestn){bestn=v.size();bestx=x;opts=move(v);}}
 if(bestx<0){int k=pc(A);if(k>best){best=k;cerr<<"N="<<N<<" size="<<k<<" calls="<<calls<<"\n";}if(nonpower(k)){cout<<"FOUND p="<<p<<" N="<<N<<" size="<<k<<" calls="<<calls<<" A=";for(int i=0;i<N;i++)if(A>>i&1)cout<<i<<',';cout<<endl;return true;}return false;}
 sort(opts.begin(),opts.end(),[&](U x,U y){if(pc(x)!=pc(y))return pc(x)<pc(y);return x<y;});
 for(U v:opts)if(dfs(A|v,B))return true;return false;
}
int main(int argc,char**argv){if(argc<3)return 2;p=stoi(argv[1]);N=stoi(argv[2]);if(argc>3)lim=stoll(argv[3]);if(p<3||N>127||N<p)return 2;set<U>fs;cov.resize(N);for(int d=1;d<N;d++)for(int x=0;x<N;x++){U f=0;for(int j=0;j<p;j++)f|=U(1)<<((x+j*d)%N);fs.insert(f);}bad.assign(fs.begin(),fs.end());for(int d=1;d*(p-2)<N;d++)for(int x=0;x+(p-2)*d<N;x++){U f=0;for(int j=0;j<p-1;j++)f|=U(1)<<(x+j*d);int y=(x+(p-1)*d)%N;if(!(f>>y&1))cov[y].push_back(f);}for(auto&v:cov){sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());}bool ok=dfs(1,0);cout<<"END p="<<p<<" N="<<N<<" calls="<<calls<<" result="<<ok<<" complete="<<(calls<=lim)<<endl;}
