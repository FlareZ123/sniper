// Independent direct enumeration of canonical rich square-free words.
// This diagnostic checks the new coupling and two-tail omission lemmas.
// g++ -O3 -std=c++17 coupling-agent27.cpp -o check && ./check 7
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <map>
#include <string>
using namespace std;
using ll=long long;
string rev(string s){reverse(s.begin(),s.end());return s;}
bool pal(const string&s,int a,int b){while(a<b)if(s[a++]!=s[b--])return false;return true;}
bool append_ok(const string&s){int n=s.size();for(int p=1;p*2<=n;p++)if(s.compare(n-2*p,p,s,n-p,p)==0)return false;int l=n-1;for(int i=0;i<n;i++)if(pal(s,i,n-1)){l=i;break;}int k=n-l;for(int i=0;i<l;i++)if(s.compare(i,k,s,l,k)==0)return false;return true;}
pair<int,int> markers(const string&s){array<int,26> f,t;f.fill(-1);t.fill(-1);for(int i=0;i<(int)s.size();i++){int x=s[i]-'a';if(f[x]<0)f[x]=i;t[x]=i;}int L=-1,R=s.size();for(int j=0;j<26;j++)if(f[j]>=0){L=max(L,f[j]);R=min(R,t[j]);}return{L,R};}
int alph(const string&s){unsigned z=0;for(char c:s)z|=1u<<(c-'a');return __builtin_popcount(z);}
bool crossing(const string&s){if(s.empty())return false;auto[l,r]=markers(s);return l<r;}
struct C{string X,Y,Z;char A,B;};
C split(const string&s){auto[l,r]=markers(s);assert(l<r);int h=r-l-1;C c{s.substr(0,l-h-1),rev(s.substr(l+1,h)),s.substr(r+h+2),s[r],s[l]};assert(s==c.X+c.A+c.Y+c.B+rev(c.Y)+c.A+c.Y+c.B+c.Z);return c;}
C reversal(C c){return {rev(c.Z),rev(c.Y),rev(c.X),c.B,c.A};}
bool contains(const string&s,char a){return s.find(a)!=string::npos;}
struct T{string X2,P,F;char c;};
T tail(C c){int p=c.X.rfind(c.A);assert(p>=0);string gap=c.X.substr(p+1);int h=gap.size()/2;assert(gap.size()%2==1&&gap==rev(gap));assert(c.Y.substr(0,h+1)==gap.substr(0,h+1));return {c.X.substr(0,p),gap.substr(0,h),c.X.substr(0,p+1)+gap.substr(0,h),gap[h]};}
map<string,ll> counts;map<string,string> witness;
void hit(const string&name,const string&s){++counts[name];if(!witness.count(name))witness[name]=s;}
void inspect(const string&w){if(!crossing(w))return;hit("crossing",w);C c=split(w);assert(!c.Y.empty());auto[l,r]=markers(c.Y);int m=alph(c.Y);char a=c.Y[r],b=c.Y[l];
 auto[wl,wr]=markers(w);string P=w.substr(wr+1);if(crossing(P)){hit("crossing_full_suffix",w);C p=split(P);assert(p.B==c.B&&c.Y==p.X+p.A+p.Y&&c.Z==rev(p.Y)+p.A+p.Y+p.B+p.Z);assert(c.Y[markers(c.Y).second]==p.A);T rr=tail(reversal(c));assert(rr.c==p.A);}
 if(contains(c.X,b)&&contains(c.Z,a)){hit("both_inner_specials_present",w);assert(!contains(c.X,c.A)&&!contains(c.Z,c.B));}
 for(C d:{c,reversal(c)}){auto[dl,dr]=markers(d.Y);char la=d.Y[dl],ra=d.Y[dr];if(!contains(d.X,d.A))continue;T t=tail(d);bool right=contains(d.Z,d.B);if(t.c!=la){hit("ordinary_repeat",w);assert(!contains(d.X,la));assert(alph(t.F)<=m-1&&alph(t.P)<=m-2);if(!right&&alph(t.P)==m-2&&alph(t.F)==m-1){hit("ordinary_full_prefix",w);if(crossing(t.P)&&crossing(t.F)){hit("ordinary_both_cross",w);assert(markers(t.F).second==(int)t.X2.size());C f=split(t.F);T v=tail(reversal(f));assert(v.c==f.Y[markers(f.Y).second]);}}continue;}
 hit("special_repeat",w);assert(!contains(d.Z,ra));if(right)hit("two_sided_special_omission",w);if(dl>=dr)continue;
 hit("strict_special_factor",w);auto[fl,fr]=markers(t.F);assert(fr==(int)t.X2.size()&&fr<fl);if(right)continue;C y=split(d.Y);assert(t.P==y.X+y.A+y.Y);bool yl=contains(y.X,y.A),yr=contains(y.Z,y.B);auto[hl,hr]=markers(y.Y);
 if(!yl){hit("shared_prefix_no_left_repeat",w);assert(alph(y.X)<=alph(y.Y));}
 else {T u=tail(y);if(u.c!=y.Y[hl]){hit("shared_prefix_ordinary_left",w);assert(alph(u.F)<=alph(y.Y)-1&&alph(u.P)<=alph(y.Y)-2);assert(t.P.size()+1==y.Y.size()+1+u.F.size()+1+u.P.size()+1);}else if(!yr){hit("nested_same_special",w);assert(!contains(d.Z,y.Y[hr]));}}
 if(yr&&!yl){T u=tail(reversal(y));if(u.c==y.Y[hr]){hit("nested_opposite_special",w);assert(!contains(y.X,y.Y[hl]));}}
 }
}
ll nodes=0;void dfs(string&s,int used,int cap){++nodes;if(used>=3)inspect(s);for(int i=0;i<min(used+1,cap);i++){s.push_back('a'+i);if(append_ok(s))dfs(s,max(used,i+1),cap);s.pop_back();}}
int main(int argc,char**argv){int cap=argc>1?atoi(argv[1]):6;string s;dfs(s,0,cap);cout<<"PASS nodes="<<nodes<<" alphabet cap="<<cap<<"\n";for(string k:{"crossing","crossing_full_suffix","both_inner_specials_present","ordinary_repeat","ordinary_full_prefix","ordinary_both_cross","special_repeat","two_sided_special_omission","strict_special_factor","shared_prefix_no_left_repeat","shared_prefix_ordinary_left","nested_same_special","nested_opposite_special"})cout<<k<<" "<<counts[k]<<" witness="<<witness[k]<<"\n";}
