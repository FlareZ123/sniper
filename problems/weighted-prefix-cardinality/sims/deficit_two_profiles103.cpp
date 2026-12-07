#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <map>
#include <string>
using namespace std; using U=uint64_t;
struct W{string w;int b,a;};vector<W> words; vector<vector<int>>groups; U tr[64][64],seed[64][64]; using P=array<int,6>; P prof{};vector<P>frontier,upper;uint64_t nodes=0,tests=0;int c,L,m,h;int n2=0;
bool dominates(P const&a,P const&b){for(int i=0;i<6;i++)if(a[i]<b[i])return false;return true;}
int id(string const&s){int r=1;for(char ch:s)r=2*r+(ch=='a');return r;}
string decode(int x){string s;while(x>1){s+=((x&1)?'a':'b');x>>=1;}reverse(s.begin(),s.end());return s;}
U cmp(string const&a,string const&b){if(a.size()<=b.size()&&b.compare(0,a.size(),a)==0)return U(1)<<id(b.substr(a.size()));if(b.size()<=a.size()&&a.compare(0,b.size(),b)==0)return U(1)<<id(a.substr(b.size()));return 0;}
bool add(U selected,U reach,int j,U &out){tests++;U news=0;for(U s=selected;s;s&=s-1)news|=seed[__builtin_ctzll(s)][j];for(U s=reach;s;s&=s-1)news|=tr[__builtin_ctzll(s)][j];if(news&2)return false;selected|=U(1)<<j;U todo=news&~reach;reach|=news;while(todo){int v=__builtin_ctzll(todo);todo&=todo-1;U n=0;for(U s=selected;s;s&=s-1)n|=tr[v][__builtin_ctzll(s)];if(n&2)return false;todo|=n&~reach;reach|=n;}out=reach;return true;}
void dfs(int k,U mask,U reach){nodes++;P p=prof;for(int i=0;i<6;i++)p[i]+=upper[k][i];for(auto const&v:frontier)if(dominates(v,p))return;
 if(k==groups.size()){frontier.erase(remove_if(frontier.begin(),frontier.end(),[](P const&v){return dominates(prof,v);}),frontier.end());frontier.push_back(prof);return;}
 for(int j:groups[k]){auto w=words[j];if(w.b==2&&n2>=c-h)continue;U out;if(add(mask,reach,j,out)){int i=(w.b-2)*3+w.a-1;prof[i]++;n2+=(w.b==2);dfs(k+1,mask|(U(1)<<j),out);n2-=(w.b==2);prof[i]--;}}
 dfs(k+1,mask,reach);
}
int main(int argc,char**argv){c=stoi(argv[1]);L=stoi(argv[2]);m=stoi(argv[3]);h=stoi(argv[4]);words.push_back({"a",0,1});words.push_back({string(L,'a')+"b"+string(c-L,'a'),1,c});if(m){words.push_back({string(m,'b'),m,0});n2=(m==2);}
 if(n2>c-h)return 0;
 map<pair<int,string>,vector<int>> gr;
 for(int n=3;n<=6;n++)for(int x=0;x<(1<<n);x++){string w;int a=__builtin_popcount((unsigned)x),b=n-a;if(b<2||b>3||a<1||a>3)continue;for(int i=0;i<n;i++)w+=((x>>i)&1)?'a':'b';string core=w.substr(w.find('b'),w.rfind('b')-w.find('b')+1);if(b==m&&core==string(b,'b'))continue;bool all=true;int gap=0;for(int k=1;k<core.size();k++){if(core[k]=='a')gap++;else{if(gap<c)all=false;gap=0;}}if(all)continue;gr[{b,core}].push_back(words.size());words.push_back({w,b,a});}
 assert(words.size()<=64);for(auto &[key,ws]:gr){sort(ws.begin(),ws.end(),[](int j,int k){return words[j].a<words[k].a;});groups.push_back(ws);}stable_sort(groups.begin(),groups.end(),[](auto const&a,auto const&b){if(words[a[0]].b!=words[b[0]].b)return words[a[0]].b<words[b[0]].b;return a.size()<b.size();});
 for(int j=0;j<words.size();j++)for(int k=0;k<words.size();k++)if(j!=k)seed[j][k]=cmp(words[j].w,words[k].w);
 for(int v=2;v<64;v++)for(int j=0;j<words.size();j++)tr[v][j]=cmp(decode(v),words[j].w);
 U initial=1,reach=0,out;int fixed=2+(m!=0);for(int j=1;j<fixed;j++){if(!add(initial,reach,j,out))return 0;initial|=U(1)<<j;reach=out;}
 upper.resize(groups.size()+1);for(int k=groups.size()-1;k>=0;k--){upper[k]=upper[k+1];P a{};for(int j:groups[k])a[(words[j].b-2)*3+words[j].a-1]=1;for(int i=0;i<6;i++)upper[k][i]+=a[i];}
 dfs(0,initial,reach);cerr<<c<<" "<<L<<" "<<m<<" "<<h<<" nodes "<<nodes<<" tests "<<tests<<" profiles "<<frontier.size()<<"\n";sort(frontier.begin(),frontier.end());for(auto p:frontier){for(int x:p)cout<<x<<" ";cout<<"\n";}
}
