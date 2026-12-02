#define main ignored_main
#include "gluecore-agent44.cpp"
#undef main
#include <set>
uint64_t cases=0,pairs=0,good=0,sf_fail=0,rich_fail=0;
bool literal_sf(const string&s){int l=s.size();for(int i=0;i<l;++i)for(int p=1;i+2*p<=l;++p)if(s.compare(i,p,s,i+p,p)==0)return false;return true;}
bool literal_rich(const string&s){set<string>p={""};for(int c=0;c<(int)s.size();++c)for(int parity=0;parity<2;++parity)for(int a=c,b=c+parity;a>=0&&b<(int)s.size()&&s[a]==s[b];--a,++b)p.insert(s.substr(a,b-a+1));return p.size()==s.size()+1;}
struct Tail{string s;vector<int> pals;int match;};
void list(const Tree&T,int id,string&s,vector<int>&p,vector<Tail>&out){auto &u=T.v[id];if(u.added>=0)p.push_back(u.added);out.push_back({s,p,u.match});for(int c=0;c<n;++c)if(u.child[c]>=0){s.push_back('0'+c);list(T,u.child[c],s,p,out);s.pop_back();}if(u.added>=0)p.pop_back();}
void checkcore(const string&y){++cases;string A(1,'0'+m),B(1,'0'+m+1),C=A+y+B+rev(y)+A+y+B;int len=C.size();unordered_map<string,int> pal;
 Tree R('0'+m,'0'+m+1,rev(y),len,pal),L('0'+m+1,'0'+m,y,len,pal);RichState rs,ls;rs.init(C);ls.init(rev(C));R.build(rs);L.build(ls);
 vector<Tail> X,Z;string s;vector<int>p;list(L,0,s,p,X);list(R,0,s,p,Z);for(auto &x:X)for(auto &z:Z){++pairs;string w=rev(x.s)+C+z.s;bool sf=x.match+z.match<(int)y.size(),r=true;for(int p:x.pals)for(int q:z.pals)if(p==q)r=false;
 bool ss=literal_sf(w),rr=literal_rich(w);if(sf!=ss||r!=rr){cerr<<"mismatch "<<y<<" x "<<x.s<<" z "<<z.s<<" predicted "<<sf<<" "<<r<<" actual "<<ss<<" "<<rr<<"\n";abort();}good+=sf&&r;sf_fail+=!sf;rich_fail+=!r;}}
void all(RichState&s,int k){if(k==m)checkcore(s.s);for(int c=0;c<min(k+1,m);++c)if(s.append('0'+c)){all(s,max(k,c+1));s.pop();}}
int main(int argc,char**argv){m=argc>1?stoi(argv[1]):3;n=m+2;RichState s;all(s,0);cout<<"m "<<m<<" cores "<<cases<<" pairs "<<pairs<<" valid "<<good<<" sf_fail "<<sf_fail<<" rich_fail "<<rich_fail<<"\n";}
