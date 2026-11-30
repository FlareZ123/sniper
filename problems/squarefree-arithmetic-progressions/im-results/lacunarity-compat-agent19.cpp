// Exact independent local check, Agent 19. g++ -O3 -std=c++17 ... && ./a.out
#include <array>
#include <cassert>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
vector<string>B={"01210212021012021201210","012102120210201021201210","0121021202102012021201210","01210212021020121021201210","0121021201210","012102010212021012021201210","0121020102120210121021201210","01210201021201210212010201210","012102010212012102012021201210","0121021201020120210201021201210","01210212021020102101201021201210","012102010212021012102012021201210","0121020102120121020120212010201210","01210201021201210212021012021201210"};
array<array<string,14>,3>H;long long cnt[6]={};
string tr(string w,int c){for(char&x:w)x='0'+(x-'0'+c)%3;return w;}
bool suffixSF(const string&w){const char*p=w.data();int n=w.size();for(int d=1;2*d<=n;d++){int i=n-2*d,j=n-d;if(p[i]!=p[j]||p[j-1]!=p[n-1])continue;bool eq=true;for(int a=i+1;a<j-1;a++)if(p[a]!=p[a+d]){eq=false;break;}if(eq)return false;}return true;}
bool appendSF(string &w,const string&b){for(char c:b){w+=c;if(!suffixSF(w))return false;}return true;}
void dfs(string&s,string&w,int limit){int k=s.size();if(k==5)return;for(int c=0;c<3;c++){if(k==0&&c!=0)continue;s+=char('0'+c);if(suffixSF(s))for(int b=0;b<limit;b++){int m=w.size();if(!appendSF(w,H[c][b])){cerr<<"square "<<s<<" "<<w<<"\n";exit(1);}cnt[k+1]++;dfs(s,w,limit);w.resize(m);}s.pop_back();}}
int main(){for(int c=0;c<3;c++)for(int b=0;b<14;b++)H[c][b]=tr(B[b],c);for(int limit:{4,14}){for(auto&c:cnt)c=0;string s,w;dfs(s,w,limit);cout<<limit<<":";for(int i=1;i<=5;i++)cout<<" "<<cnt[i];cout<<"\n";}string seed="012021201210201021012102012021012102120102012102120210",proj;for(size_t i=1;i<seed.size();i+=3)proj+=seed[i];assert(seed.size()==54&&proj=="120102101210201021");for(string b:{seed,proj})for(string s:{"010","012","020","021"}){string w;for(char c:s)assert(appendSF(w,tr(b,c-'0')));}cout<<"seed checks pass\n";}
