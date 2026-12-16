// Bounded search of context-dependent codings of h6 fixed point.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Mask=uint64_t;
const array<string,6> H={"ace","adf","bdf","bdc","afe","bce"};
vector<string> D,alphabet;vector<int> source,order,a;vector<vector<vector<int>>> checks;
map<Mask,set<vector<int>>> F;vector<uint64_t> nodes,rejected;
int M,L,W;bool erase_ok;uint64_t local_leaves=0,empty_map=0,solutions=0;int max_period=0;
int bad(const string&s){assert(s.size()<(1<<20));vector<int64_t>p(s.size()+1);for(size_t i=0;i<s.size();i++)p[i+1]=p[i]+(int64_t(1)<<(20*(s[i]-'0')));for(int k=2;2*k<=(int)s.size();k++)for(int i=0;i+2*k<=(int)s.size();i++)if(p[i+2*k]-p[i+k]==p[i+k]-p[i])return k;return 0;}
void domain(string s){if(bad(s))return;if(!s.empty()||erase_ok)D.push_back(s);if((int)s.size()==L)return;for(char c='0';c<='2';c++)domain(s+c);}
string image(const vector<int>&f){string out;for(int x:f)out+=D[a[x]];return out;}
bool canon(int depth){int n=0;for(int j=0;j<=depth;j++)for(char c:D[a[order[j]]]){if(c-'0'>n)return false;if(c-'0'==n)n++;}return true;}
void dfs(int depth){nodes[depth]++;if(depth==M){local_leaves++;string out=image(source);if(out.empty()){empty_map++;return;}int k=bad(out);if(k){max_period=max(max_period,k);return;}solutions++;cout<<"survivor ";for(int i=0;i<M;i++)cout<<alphabet[i]<<":"<<D[a[i]]<<" ";cout<<endl;return;}
 int v=order[depth];for(int i=0;i<(int)D.size();i++){a[v]=i;if(!canon(depth))continue;bool ok=true;for(auto&f:checks[depth])if(bad(image(f))){ok=false;break;}if(!ok){rejected[depth+1]++;continue;}dfs(depth+1);}}
int main(int argc,char**argv){int K=argc>1?stoi(argv[1]):2;L=argc>2?stoi(argv[2]):1;W=argc>3?stoi(argv[3]):16;erase_ok=argc>4&&stoi(argv[4]);string s="a";for(int i=0;i<7;i++){string t;for(char c:s)t+=H[c-'a'];s=t;}
 set<string> A;for(int i=0;i+K<=(int)s.size();i++)A.insert(s.substr(i,K));alphabet.assign(A.begin(),A.end());M=alphabet.size();assert(M<=63);for(int i=0;i+K<=(int)s.size();i++)source.push_back(lower_bound(alphabet.begin(),alphabet.end(),s.substr(i,K))-alphabet.begin());
 for(int i=0;i<(int)source.size();i++){Mask m=0;vector<int>f;for(int k=0;k<W&&i+k<(int)source.size();k++){f.push_back(source[i+k]);m|=Mask(1)<<f.back();if((k+1)*L>=4)F[m].insert(f);}}
 // Maximal factors per support: any contained factor is redundant.
 for(auto&[m,v]:F){set<vector<int>>t;for(auto &x:v){bool inside=false;for(auto&y:v)if(x.size()<y.size()&&search(y.begin(),y.end(),x.begin(),x.end())!=y.end()){inside=true;break;}if(!inside)t.insert(x);}v=move(t);}
 domain("");a.resize(M);checks.resize(M);nodes.resize(M+1);rejected.resize(M+1);
 // Score cumulative constraints contained in each prefix. Greedy from every possible first variable.
 vector<pair<Mask,double>> weights;for(auto&[m,v]:F){double weight=0;for(auto&f:v)weight+=max(1.,double(f.size()*L-3));weights.push_back({m,weight});}
 auto score=[&](Mask m){double z=0;for(auto [q,w]:weights)if((m&q)==q)z+=w;return z;};
 vector<double> best;
 for(int first=0;first<M;first++){vector<int>o={first};vector<double>sc;Mask m=Mask(1)<<first;for(int depth=1;depth<M;depth++){int bi=-1;double bv=-1;for(int i=0;i<M;i++)if(!(m&(Mask(1)<<i))){double v=score(m|(Mask(1)<<i));if(v>bv){bv=v;bi=i;}}m|=Mask(1)<<bi;o.push_back(bi);sc.push_back(bv);}if(best.empty()||sc>best){best=sc;order=o;}}
 Mask used=0;for(int depth=0;depth<M;depth++){Mask b=Mask(1)<<order[depth];used|=b;for(auto&[m,v]:F)if((m&used)==m&&(m&b))for(auto&f:v)checks[depth].push_back(f);sort(checks[depth].begin(),checks[depth].end(),[](auto &x,auto &y){return x.size()>y.size();});}
 cout<<"K="<<K<<" L="<<L<<" W="<<W<<" source="<<source.size()<<" alphabet="<<M<<" domain="<<D.size()<<"\norder:";for(int x:order)cout<<" "<<alphabet[x];cout<<"\nchecks:";for(auto&x:checks)cout<<" "<<x.size();cout<<endl;
 dfs(0);cout<<"nodes:";for(auto x:nodes)cout<<" "<<x;cout<<"\nrejected:";for(auto x:rejected)cout<<" "<<x;cout<<"\nlocal_leaves="<<local_leaves<<" empty_map="<<empty_map<<" max_witness_period="<<max_period<<"\nsolutions="<<solutions<<endl;
}
