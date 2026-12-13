#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <tuple>
#include <vector>
using namespace std; using U=uint64_t; using Ed=pair<int,int>;
const U FULL=~U(0);
struct Config { vector<Ed> ie; vector<vector<int>> groups; };
vector<Config> cs={
 {{},{{3,3,4},{4,5,5}}}, // 3
 {{},{{3,3,4,4,5,5}}}, //4
 {{},{{3,3,4,5},{4,5}}}, //5
 {{},{{3,4},{3,5},{4,5}}}, //6
 {{},{{3,4,5},{3,4,5}}}, //7
 {{{3,4}},{{3,4,5,5}}}, //9
 {{{3,4}},{{3,5},{4,5}}}, //10
 {{{3,4},{3,5}},{{4,5}}} //11
};
vector<int> names={3,4,5,6,7,9,10,11};
int parity(int x){return __builtin_parity((unsigned)x);}
int pc(int x){return __builtin_popcount((unsigned)x);}
U xorperm(U m,int k){
 // position t goes to t xor k
 static constexpr U masks[6]={0x5555555555555555ULL,0x3333333333333333ULL,0x0f0f0f0f0f0f0f0fULL,0x00ff00ff00ff00ffULL,0x0000ffff0000ffffULL,0x00000000ffffffffULL};
 for(int i=0;i<6;i++)if(k>>i&1){int s=1<<i;m=((m&masks[i])<<s)|((m&~masks[i])>>s);}return m;
}
vector<Ed> active(Config c){vector<Ed> a={{0,1},{1,2},{0,2},{0,3},{1,4},{2,5}};a.insert(a.end(),c.ie.begin(),c.ie.end());for(int j=0;j<(int)c.groups.size();j++)for(int u:c.groups[j])a.emplace_back(u,6+j);return a;}
vector<int> cuts(Config c){auto a=active(c);int n=6+c.groups.size();vector<int> r;for(int m=1;m<(1<<(n-1));m++){int d=0;for(auto [u,v]:a)d+=((m>>u)^(m>>v))&1;if(d==2)r.push_back(m);assert(d>=2);}return r;}
vector<vector<Ed>> covers(Config c){auto C=cuts(c);if(C.empty())return {{}};int n=6+c.groups.size(),full=(1<<C.size())-1;vector<pair<Ed,int>> edges;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){int m=0;for(int j=0;j<(int)C.size();j++)if(((C[j]>>a)^(C[j]>>b))&1)m|=1<<j;if(m)edges.push_back({{a,b},m});}
 vector<vector<Ed>> out;vector<int> is;auto rec=[&](auto&&self,int start,int mask)->void{if(mask==full){for(int i:is){int q=0;for(int j:is)if(i!=j)q|=edges[j].second;if(q==full)return;}vector<Ed> e;for(int i:is)e.push_back(edges[i].first);out.push_back(e);return;}for(int i=start;i<(int)edges.size();i++)if((mask|edges[i].second)!=mask){is.push_back(i);self(self,i+1,mask|edges[i].second);is.pop_back();}};rec(rec,0,0);return out;}
// All f patterns: outer three vertices same common phase F, and odd relative defect in triangle.
const array<int,8> fs={1,2,4,7,62,61,59,56};
struct Result{ long long bad=0; array<int,4> sample={}; };
Result check(Config c,vector<Ed> reserve,int signs){
 auto A=active(c);int m=A.size(),g=c.groups.size(),N=6+g;vector<Ed> edges=A;edges.insert(edges.end(),reserve.begin(),reserve.end());int G=1<<g,odd=0;for(int j=0;j<g;j++)if(c.groups[j].size()%2)odd|=1<<j;
 U sub[8]={};for(int i=0;i<8;i++)for(int t=0;t<64;t++){
  bool ok=true;for(auto [u,v]:A)if(v<6&&u<6&&(((fs[i]>>u)^(fs[i]>>v))&1)&&(((t>>u)^(t>>v))&1)){ok=false;break;}if(ok)sub[i]|=U(1)<<t;
 }
 // Store bitset of achievable high patterns for each marked incidence parity and group parity.
 U H[64][8]{};
 for(int z=0;z<(1<<(int)edges.size());z++){
  int R[9]={};int sg=0;
  for(int j=0;j<(int)edges.size();j++){auto [u,v]=edges[j];int sign=0;if(j>=m&&u<6&&v<6){sign=(signs>>sg)&1;sg++;}if(z>>j&1){R[u]++;R[v]+=sign?-1:1;}}
  int p=0,h=0,P=0;for(int j=0;j<6;j++){int r=(R[j]+16)%4;p|=(r&1)<<j;h|=(r>>1)<<j;}for(int j=0;j<g;j++)P|=(R[6+j]&1)<<j;
  H[p][P]|=U(1)<<h;
 }
 U good[64][8][8]{};
 for(int p=0;p<64;p++)for(int P=0;P<G;P++)if(parity(p)^parity(P))for(int i=0;i<8;i++){
  int F=i>=4,f=fs[i];U h=H[p^f][P^(F?odd:0)],mask=0;
  while(h){int k=__builtin_ctzll(h);h&=h-1;mask|=xorperm(sub[i],k);if(mask==FULL)break;}
  good[p][P][i]=mask;
 }
 Result res;
 for(int p=0;p<64;p++)for(int P=0;P<G;P++)if(parity(p)^parity(P))for(int s=0;s<64;s++){
  U mask=0;for(int i=0;i<8;i++){mask|=xorperm(good[p][P][i],fs[i]&(~s));if(mask==FULL)break;}
  if(mask!=FULL){if(!res.bad)res.sample={p,P,s,(int)__builtin_ctzll(~mask)};res.bad+=64-__builtin_popcountll(mask);}
 }
 return res;
}
// Diamond: ports 0,1, interior 2,3. Retain one reserve pair
// crossing the two-active cut, with its marked endpoint w.
int fbit(int ty,int r){return (r&1)^(ty&1);}
int qbit(int ty,int r){return ((r&3)>>1)^((ty>>1)&1)^(fbit(ty,r)&(1^((ty>>2)&1)));}
bool safe(int ta,int ra,int tb,int rb){return fbit(ta,ra)==fbit(tb,rb)||qbit(ta,ra)==qbit(tb,rb);}
void diamond(){
 vector<Ed> E={{0,2},{0,3},{1,2},{1,3},{2,3}};
 int total=0;
 for(int w=0;w<4;w++)for(int x=0;x<4096;x++){
  int t[4],P=1;for(int j=0;j<4;j++){t[j]=(x>>(3*j))&7;P^=t[j]&1;}
  bool good=false;
  for(int mode=0;mode<8&&!good;mode++){
   int F=mode&1,e=(mode>>1)&1,a=(mode>>2)&1,b=a^e^P,mask=0;
   for(int z=0;z<32;z++){
    int r[4]={a,b,0,0};r[w]+=e;
    for(int j=0;j<5;j++)if(z>>j&1){r[E[j].first]++;r[E[j].second]++;}
    bool ok=true;for(auto [u,v]:E)if(!safe(t[u],r[u],t[v],r[v])){ok=false;break;}
    if(ok)for(int q=0;q<4;q++)if((fbit(t[0],r[0])==F||qbit(t[0],r[0])==(q>>1))&&(fbit(t[1],r[1])==F||qbit(t[1],r[1])==(q&1)))mask|=1<<q;
   }
   good=mask==15;
  }
  assert(good);total++;
 }
 assert(total==16384);cout<<"diamond profiles "<<total<<" all pass\n";
}
int main(int argc,char**argv){int sel=argc>1?atoi(argv[1]):-1;if(sel<0||sel==0)diamond();long long totalPatterns=0,totalProfiles=0;const int expected[]={149,1,7,237,1,1,37,6};for(int i=0;i<(int)cs.size();i++){if(sel>=0&&sel!=names[i])continue;auto c=cs[i];auto R=covers(c);long long n=0,bad=0,badgraphs=0;cerr<<"config "<<names[i]<<" covers "<<R.size()<<"\n";for(auto r:R){int bits=0;for(auto [u,v]:r)bits+=u<6&&v<6;for(int signs=0;signs<(1<<bits);signs++){auto q=check(c,r,signs);n++;if(q.bad){bad+=q.bad;badgraphs++;if(badgraphs<=6){cout<<"FAIL config "<<names[i]<<" reserve ";for(auto [u,v]:r)cout<<u<<"-"<<v<<",";cout<<" signs "<<signs<<" bad "<<q.bad<<" sample ";for(int k:q.sample)cout<<k<<",";cout<<"\n";}}}}cout<<"config "<<names[i]<<" patterns "<<n<<" failed "<<badgraphs<<" bad profiles "<<bad<<"\n"<<flush;assert(bad==0&&n==expected[i]);totalPatterns+=n;totalProfiles+=n*(1LL<<(17+c.groups.size()));}if(sel<0){assert(totalPatterns==439&&totalProfiles==352321536);cout<<"PASS "<<totalPatterns<<" signed reserve covers, "<<totalProfiles<<" profiles\n";}}
