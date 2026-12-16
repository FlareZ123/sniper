#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;using U=uint32_t;
int main(int argc,char**argv){assert(argc>=2);int w=atoi(argv[1]),N=argc>2?atoi(argv[2]):200;assert(w>0&&w<31);vector<U>M,H1,H2;vector<int>P;U all=(1u<<w)-1;
auto gen=[&](auto&&self,int i,U a,int k)->void{if(i>=w){M.push_back(a);U h=a|(a<<1)|(a>>1);H1.push_back(h&all);H2.push_back((h|(a<<2)|(a>>2))&all);P.push_back(k);return;}self(self,i+1,a,k);self(self,i+4,a|(1u<<i),k+1);};gen(gen,0,0,0);int m=M.size();cerr<<"m="<<m<<endl;
vector<vector<int>> ad(m);vector<int> st(m+1);for(int b=0;b<m;b++){for(int a=0;a<m;a++)if(!(M[a]&H2[b]))ad[b].push_back(a);st[b+1]=st[b]+ad[b].size();}int Q=st[m];cerr<<"pairs="<<Q<<endl;
vector<vector<int>> rev(m);for(int b=0;b<m;b++)for(int c:ad[b])rev[b].push_back(st[c]+(lower_bound(ad[c].begin(),ad[c].end(),b)-ad[c].begin()));
vector<int> start(Q+1),as;for(int c=0;c<m;c++)for(int ib=0;ib<(int)ad[c].size();ib++){int b=ad[c][ib],q=st[c]+ib;for(int a:ad[b])if(!(M[a]&H1[c]))as.push_back(a);start[q+1]=as.size();}int S=as.size();cerr<<"triples="<<S<<endl;
vector<vector<pair<int,int>>> dest(Q);for(int c=0;c<m;c++)for(int ib=0;ib<(int)ad[c].size();ib++){int b=ad[c][ib],q=st[c]+ib;for(int id=0;id<(int)ad[c].size();id++){int d=ad[c][id];if(M[b]&H1[d])continue;int z=rev[c][id];int t=lower_bound(as.begin()+start[z],as.begin()+start[z+1],b)-as.begin();assert(t<start[z+1]&&as[t]==b);dest[q].push_back({d,t});}}
int edges=0;for(auto&v:dest)edges+=v.size();cerr<<"dest="<<edges<<endl;
constexpr int NEG=-1000000;vector<int>D(S,NEG),E(S,NEG);D[0]=0;int R=(w%2)?5:w+2;vector<vector<int>>hist(R);hist[0]=D;
for(int n=1;n<=N;n++){fill(E.begin(),E.end(),NEG);for(int q=0;q<Q;q++)for(auto [d,t]:dest[q]){int z=NEG;for(int i=start[q];i<start[q+1];i++)if(!(M[as[i]]&M[d]))z=max(z,D[i]);if(z!=NEG)E[t]=z+P[d];}swap(D,E);int v=*max_element(D.begin(),D.end());cout<<w<<" "<<n<<" "<<v<<endl;for(int p=1;p<=min(n,R-1);p++){auto &old=hist[(n-p)%R];int delta=v-*max_element(old.begin(),old.end());bool eq=true;for(int i=0;i<S;i++)if(D[i]!=(old[i]==NEG?NEG:old[i]+delta)){eq=false;break;}if(eq){cerr<<"PERIOD "<<n-p<<" -> "<<n<<" p="<<p<<" delta="<<delta<<endl;return 0;}}hist[n%R]=D;}
cerr<<"No affine repeat within length limit"<<endl;return 1;
}
