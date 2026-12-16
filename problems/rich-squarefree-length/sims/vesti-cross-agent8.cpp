#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using ll=long long;
string rev(string s){reverse(s.begin(),s.end());return s;}
bool palindrome(const string& s,int l,int r){while(l<r)if(s[l++]!=s[r--])return false;return true;}
bool validAppend(const string& s){int n=s.size();for(int p=1;p*2<=n;p++)if(s.compare(n-2*p,p,s,n-p,p)==0)return false;int l=n-1;for(int i=0;i<n;i++)if(palindrome(s,i,n-1)){l=i;break;}int k=n-l;for(int i=0;i<l;i++)if(s.compare(i,k,s,l,k)==0)return false;return true;}
pair<int,int> specials(const string& s){array<int,26> f,t;f.fill(-1);t.fill(-1);for(int i=0;i<(int)s.size();i++){int x=s[i]-'a';if(f[x]<0)f[x]=i;t[x]=i;}int L=-1,R=s.size();for(int j=0;j<26;j++)if(f[j]>=0){L=max(L,f[j]);R=min(R,t[j]);}return {L,R};}
int alph(const string&s){int a=0;for(char c:s)a|=1<<(c-'a');return __builtin_popcount((unsigned)a);}
struct Cross{string X,Y,Z;char A,B;};
Cross cross(const string&s){auto [l,r]=specials(s);assert(l<r);int h=r-l-1;string y=rev(s.substr(l+1,h));char A=s[r],B=s[l];assert(l>=h+1&&r+h+1<(int)s.size());Cross t{s.substr(0,l-h-1),y,s.substr(r+h+2),A,B};assert(s==t.X+A+y+B+rev(y)+A+y+B+t.Z);return t;}
struct Tail{string X2,P,L;char c;};
Tail tail(const Cross&t){auto k=t.X.rfind(t.A);assert(k!=string::npos);string gap=t.X.substr(k+1);assert(gap.size()%2==1&&gap==rev(gap));int h=gap.size()/2;string p=gap.substr(0,h);char c=gap[h];assert(gap==p+c+rev(p));assert(t.Y.substr(0,h+1)==p+c);string x2=t.X.substr(0,k);assert(x2.find(c)==string::npos);return {x2,p,x2+t.A+p,c};}
ll nodes=0,crosses=0,leftRepeat=0,special=0,innerCross=0,specialOnly=0,deep=0,case1=0,both=0,coincidentCross=0;array<ll,12> byAlpha{};
void inspect(const string&s){if(alph(s)<3)return;auto [l,r]=specials(s);if(l>=r)return;crosses++;auto w=cross(s);bool a=w.X.find(w.A)!=string::npos,b=w.Z.find(w.B)!=string::npos;if(!a&&!b)case1++;if(a&&b)both++;if(!a)return;leftRepeat++;if(w.Y.empty())return;auto [ly,ry]=specials(w.Y);auto t=tail(w);if(t.c!=w.Y[ly])return;special++;assert(alph(t.L)==alph(s)-2);if(!b){specialOnly++;assert(w.Z.find(w.Y[ry])==string::npos);}if(ly==ry&&!b){auto [ll,rl]=specials(t.L);if(ll<rl){auto [lp,rp]=specials(t.P);assert(lp<rp);auto p=cross(t.P);string V=w.Y.substr(ly+1);string initial=rev(p.Z)+p.B+rev(p.Y)+p.A;assert(V.substr(0,initial.size())==initial);assert(V.find(p.B,initial.size())==string::npos);coincidentCross++;}}if(ly>=ry)return;innerCross++;auto [ll,rl]=specials(t.L);assert(rl==(int)t.X2.size());assert(rl<ll&&t.L[rl]!=t.L[ll]);if(b)return;auto y=cross(w.Y);if(y.X.find(y.A)==string::npos||y.Z.find(y.B)!=string::npos||y.Y.empty())return;auto u=tail(y);auto [ly2,ry2]=specials(y.Y);if(u.c!=y.Y[ly2])return;deep++;assert(w.Z.find(y.Y[ry2])==string::npos);}
void dfs(string&s,int used,int cap){nodes++;byAlpha[used]++;inspect(s);for(int i=0;i<min(used+1,cap);i++){s.push_back('a'+i);if(validAppend(s))dfs(s,max(used,i+1),cap);s.pop_back();}}
int main(int argc,char**argv){int cap=argc>1?atoi(argv[1]):6;assert(cap>=1&&cap<=8);string s;dfs(s,0,cap);cout<<"PASS nodes="<<nodes<<" crossing="<<crosses<<" left-repeat="<<leftRepeat<<" special-center="<<special<<" special-inner-crossing="<<innerCross<<" special-only="<<specialOnly<<" nested-missing-marker="<<deep<<" neither-repeat="<<case1<<" coincident-cross="<<coincidentCross<<" both-repeat="<<both<<"\n";for(int i=0;i<=cap;i++)cout<<i<<":"<<byAlpha[i]<<" ";cout<<"\n";}
