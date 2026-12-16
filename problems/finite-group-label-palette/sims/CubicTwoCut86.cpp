#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <tuple>
#include <vector>
using namespace std;using U=uint32_t;using Ed=pair<int,int>;
const U FULL=65535;
vector<vector<vector<int>>> cs={{{1,1,2},{2,3,3}},{{1,1,2,2,3,3}},{{1,1,2,3},{2,3}},{{1,2},{1,3},{2,3}},{{1,2,3},{1,2,3}}};
vector<int> names={3,4,5,6,7};
int parity(int x){return __builtin_parity((unsigned)x);}
U xorperm(U m,int k){static constexpr U masks[4]={0x5555,0x3333,0x0f0f,0x00ff};for(int i=0;i<4;i++)if(k>>i&1){int s=1<<i;m=((m&masks[i])<<s)|((m&(FULL^masks[i]))>>s);}return m;}
vector<Ed> active(vector<vector<int>> c){vector<Ed> a={{0,1},{0,2},{0,3}};for(int j=0;j<(int)c.size();j++)for(int u:c[j])a.emplace_back(u,4+j);return a;}
vector<int> cuts(vector<vector<int>> c){auto a=active(c);int n=4+c.size();vector<int> r;for(int m=1;m<(1<<(n-1));m++){int d=0;for(auto [u,v]:a)d+=((m>>u)^(m>>v))&1;if(d==2)r.push_back(m);assert(d>=2);}return r;}
vector<vector<Ed>> covers(vector<vector<int>> c){auto C=cuts(c);if(C.empty())return {{}};int n=4+c.size(),full=(1<<C.size())-1;vector<pair<Ed,int>> edges;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){int m=0;for(int j=0;j<(int)C.size();j++)if(((C[j]>>a)^(C[j]>>b))&1)m|=1<<j;if(m)edges.push_back({{a,b},m});}
 vector<vector<Ed>> out;vector<int> is;auto rec=[&](auto&&self,int start,int mask)->void{if(mask==full){for(int i:is){int q=0;for(int j:is)if(i!=j)q|=edges[j].second;if(q==full)return;}vector<Ed> e;for(int i:is)e.push_back(edges[i].first);out.push_back(e);return;}for(int i=start;i<(int)edges.size();i++)if((mask|edges[i].second)!=mask){is.push_back(i);self(self,i+1,mask|edges[i].second);is.pop_back();}};rec(rec,0,0);return out;}
struct Result{long long bad=0;array<int,4> sample={};set<pair<int,int>> badp;};
Result check(vector<vector<int>> c,vector<Ed> reserve,int signs){auto A=active(c);int m=A.size(),g=c.size(),G=1<<g,odd=0;vector<Ed> edges=A;edges.insert(edges.end(),reserve.begin(),reserve.end());for(int j=0;j<g;j++)if(c[j].size()%2)odd|=1<<j;
 U H[16][8]{};
 for(int z=0;z<(1<<(int)edges.size());z++){
  int R[7]={};int sg=0;
  for(int j=0;j<(int)edges.size();j++){auto [u,v]=edges[j];int sign=0;if(j>=m&&u<4&&v<4){sign=(signs>>sg)&1;sg++;}if(z>>j&1){R[u]++;R[v]+=sign?-1:1;}}
  int p=0,h=0,P=0;for(int j=0;j<4;j++){int r=(R[j]+16)%4;p|=(r&1)<<j;h|=(r>>1)<<j;}for(int j=0;j<g;j++)P|=(R[4+j]&1)<<j;H[p][P]|=1u<<h;
 }
 U good[16][8][2]{};const int fs[2]={1,14};const U sub=(1u<<0)|(1u<<15);
 for(int p=0;p<16;p++)for(int P=0;P<G;P++)if(parity(p)^parity(P))for(int i=0;i<2;i++){
  int F=i,f=fs[i];U h=H[p^f][P^(F?odd:0)],mask=0;while(h){int k=__builtin_ctz(h);h&=h-1;mask|=xorperm(sub,k);if(mask==FULL)break;}good[p][P][i]=mask;
 }
 Result res;for(int p=0;p<16;p++)for(int P=0;P<G;P++)if(parity(p)^parity(P))for(int s=0;s<16;s++){
  U mask=xorperm(good[p][P][0],fs[0]&(~s))|xorperm(good[p][P][1],fs[1]&(~s));if(mask!=FULL){if(!res.bad)res.sample={p,P,s,(int)__builtin_ctz(FULL^mask)};res.bad+=16-__builtin_popcount(mask);res.badp.insert({p,P});}
 }
 return res;
}
int main(){long long totalPatterns=0,totalProfiles=0,totalBad=0;const int expected[]={304,7,40,711,8};for(int i=0;i<(int)cs.size();i++){auto c=cs[i];auto R=covers(c);long long n=0,bad=0,badgraphs=0;set<pair<int,int>> badp;for(auto rr:R)for(int w=1;w<4+(int)c.size();w++){
 auto r=rr;if(find(r.begin(),r.end(),Ed(0,w))==r.end())r.push_back({0,w});
 int bits=0;for(auto [u,v]:r)bits+=u<4&&v<4;for(int signs=0;signs<(1<<bits);signs++){auto q=check(c,r,signs);n++;if(q.bad){assert(names[i]==7&&r.size()==1&&r[0].first==0&&r[0].second>=1&&r[0].second<=3&&signs==0&&q.bad==64);bad+=q.bad;badgraphs++;badp.insert(q.badp.begin(),q.badp.end());if(badgraphs<=10){cout<<"FAIL config "<<names[i]<<" reserve ";for(auto [u,v]:r)cout<<u<<"-"<<v<<",";cout<<" signs "<<signs<<" bad "<<q.bad<<" sample ";for(int k:q.sample)cout<<k<<",";cout<<"\n";}}}}
 cout<<"config "<<names[i]<<" signed "<<n<<" failed "<<badgraphs<<" bad profiles "<<bad<<"\n";assert(n==expected[i]);totalPatterns+=n;totalProfiles+=n*(1LL<<(11+c.size()));totalBad+=bad;}assert(totalPatterns==1070&&totalProfiles==14561280&&totalBad==192);cout<<"PASS except impossible parallel-pair geometry: "<<totalPatterns<<" signed patterns, "<<totalProfiles<<" profiles, "<<totalBad<<" exceptional profiles\n";}
