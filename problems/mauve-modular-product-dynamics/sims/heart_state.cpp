// Exact bounded normalized-pair state graph. Compile with g++ -std=c++17 -O3.
// Run with arguments 8 720720, where 720720=lcm(1,...,16).
#include <bits/stdc++.h>
using namespace std; using ll=long long;
int main(int argc,char**argv){
 if(argc!=3)return 2;
 int M=atoi(argv[1]);ll L=atoll(argv[2]);
 if(M<1||M>100||L<1)return 2;
 for(int k=1;k<=2*M;k++)if(L%k){cerr<<"L is not a common multiple of all sums\n";return 2;}
 vector<pair<int,int>> pairs;vector<int> idx((M+1)*(M+1),-1);
 auto get=[&](int a,int b){return a*(M+1)+b;};
 for(int a=1;a<=M;a++)for(int b=1;b<=M;b++)if(gcd(a,b)==1 && L%(a+b)==0){idx[get(a,b)]=pairs.size();pairs.push_back({a,b});}
 cerr<<"M="<<M<<" L="<<L<<" pairs="<<pairs.size()<<" states="<<pairs.size()*L<<"\n";
 if(pairs.size()*L>200000000)return 2;
 vector<unsigned char> status(pairs.size()*L,0);
 vector<ll> path; vector<int> gains;
 auto encode=[&](int a,int b,ll d)->ll{if(a<1||b<1||a>M||b>M)return -1;int i=idx[get(a,b)];if(i<0)return -1;return i*L+d;};
 auto step=[&](ll v,int &g)->ll{auto [a,b]=pairs[v/L];ll d=v%L,s=a+b,r=((d%s)*a*b)%s; if(r==0){g=1;return -1;}g=gcd((ll)b,r);return encode(b/g,r/g,(d*g)%L);};
 for(ll v=0;v<(ll)status.size();v++){
   if(status[v])continue;path.clear();gains.clear();ll w=v;
   while(w>=0&&!status[w]){status[w]=1;path.push_back(w);int g;w=step(w,g);gains.push_back(g);}
   if(w>=0&&status[w]==1){auto it=find(path.begin(),path.end(),w);assert(it!=path.end());int i=it-path.begin();if(any_of(gains.begin()+i,gains.end(),[](int g){return g>1;})){
     cout<<"FOUND period="<<path.size()-i<<" L="<<L<<"\n";
     for(;i<(int)path.size();i++){auto [a,b]=pairs[path[i]/L];cout<<a<<","<<b<<",d="<<path[i]%L<<",g="<<gains[i]<<"\n";}return 1;
   }}
   for(ll w:path)status[w]=2;
 }
 cerr<<"no expanding cycles\n";
}
