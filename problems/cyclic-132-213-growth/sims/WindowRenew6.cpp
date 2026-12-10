#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;using V=vector<int>;using W=__uint128_t;
struct Edge{int c,j;};
U key(const V&p){U u=0;for(int a:p){assert(a>=0&&a<64);u=(u<<6)|a;}return u;}
V unpack(U u){V p;while(u){p.push_back(u&63);u>>=6;}reverse(p.begin(),p.end());return p;}
V clip(const V&q,int w,int M){int z=find(q.begin(),q.end(),0)-q.begin(),n=q.size();assert(z>0&&z<n-1);if(q.front()>M||q.back()>M)return {};int l=0,r=n;while(l<z&&l<w&&q[l]<=M)++l;while(r>z+1&&n-r<w&&q[r-1]<=M)--r;V p(q.begin(),q.begin()+l);p.push_back(0);p.insert(p.end(),q.begin()+r,q.end());if(find(p.begin(),p.end(),1)==p.end())return {};return p;}
int main(int argc,char**argv){assert(argc==6);int w=stoi(argv[1]),M=stoi(argv[2]),N=stoi(argv[3]);U num=stoull(argv[4]),den=stoull(argv[5]);assert(w<=4&&M<64&&num<den);
 V root(w,2);root.push_back(0);root.insert(root.end(),w-1,2);root.push_back(1);vector<U>S{key(root)};unordered_map<U,int>ix{{S[0],0}};vector<vector<Edge>>E;
 for(int i=0;i<(int)S.size();++i){V p=unpack(S[i]);int a=p.front(),b=p.back();assert(a>b&&b>0&&count(p.begin(),p.end(),0)==1);vector<Edge>es;auto add=[&](int c,V q){assert(c>0&&c<=M);q=clip(q,w,M);if(q.empty())return;U k=key(q);auto [it,newq]=ix.emplace(k,S.size());if(newq)S.push_back(k);es.push_back({c,it->second});};
 V q=p;q[0]=2*a-b;q.back()=a;add(a-b,q);
 for(int rev=0;rev<2;++rev){int a=p[0];if(p[1]){q={a+2*p[1]};q.insert(q.end(),p.begin()+2,p.end());q.push_back(p[1]);add(p[1],q);}q=p;q[0]=2*a;q.push_back(a);add(a,q);reverse(p.begin(),p.end());}E.push_back(move(es));}
 size_t ec=0;for(auto&r:E)ec+=r.size();cout<<"full "<<S.size()<<" "<<ec<<endl;
 vector<vector<int>>R(S.size());for(int i=0;i<(int)S.size();++i)for(auto e:E[i])R[e.j].push_back(i);
 vector<int>map(S.size(),-1),Q{0};map[0]=0;for(int i=0;i<(int)Q.size();++i)for(int j:R[Q[i]])if(map[j]<0){map[j]=Q.size();Q.push_back(j);}
 vector<vector<Edge>>F(Q.size());ec=0;for(int i=0;i<(int)Q.size();++i)for(auto e:E[Q[i]])if(map[e.j]>=0){F[i].push_back({e.c,map[e.j]});++ec;}cout<<"core "<<Q.size()<<" "<<ec<<endl;
 E.clear();R.clear();S.clear();ix.clear();Q.clear();map.clear();
 const U K=1000000000000ULL,cap=100*K;vector<U>wt(M+1);wt[0]=K;for(int c=1;c<=M;++c)wt[c]=(W)wt[c-1]*num/den;
 vector<vector<U>>dp(M+1,vector<U>(F.size(),0));dp[0][0]=K;
 for(int t=1;t<=N;++t){auto &out=dp[t%(M+1)];U ret=0;for(int i=0;i<(int)F.size();++i){U s=0;for(auto e:F[i])if(e.c<=t){s+=((W)wt[e.c]*dp[(t-e.c)%(M+1)][e.j])/K;}s=min(s,cap);if(i==0){ret=s;out[0]=K;}else out[i]=s;}if(t%50==0||ret>K)cout<<t<<" "<<ret<<" / "<<K<<endl;if(ret>K){cout<<"PASS"<<endl;return 0;}}
 cout<<"FAIL"<<endl;return 1;
}
