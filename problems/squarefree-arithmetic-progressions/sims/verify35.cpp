// Read two uncompressed template lines from standard input.
// Exact, divide-and-conquer square-freeness and synchronization certificate.
#include <array>
#include <functional>
#include <iostream>
#include <stdexcept>
#include <string>
#include <string_view>
#include <vector>
using namespace std;
bool crossing_ok(string_view s,int n){int m=s.size();for(int d=1;2*d<=m;d++){int anchors[]={n-d,n-1};for(int z:anchors){if(z<0||z+d>=m||s[z]!=s[z+d])continue;int cnt=1,i=z-1;while(i>=0&&cnt<d&&s[i]==s[i+d]){--i;++cnt;}i=z+1;while(i+d<m&&cnt<d&&s[i]==s[i+d]){++i;++cnt;}if(cnt>=d)return false;}}return true;}
bool sf(string_view s){if(s.size()<2)return true;int n=s.size()/2;return sf(s.substr(0,n))&&sf(s.substr(n))&&crossing_ok(s,n);}
vector<string> factors(int n){vector<string>v;string s;function<void()>gen=[&](){if(int(s.size())==n){v.push_back(s);return;}for(char c='0';c<='2';c++){s+=c;if(sf(s))gen();s.pop_back();}};gen();return v;}
string shift(string s,int a){for(char&c:s)c='0'+(c-'0'+a)%3;return s;}
void check(bool p,const char*s){if(!p)throw runtime_error(s);}
void edge(const string&a,const string&b,const vector<string>&F3,const vector<string>&F6){int n=a.size();check(n>0&&int(b.size())==n&&a[0]==b[0],"common injective column missing");check(sf(a)&&sf(b),"template not square-free");string D[3][3];for(int i=0;i<3;i++){D[i][(i+1)%3]=shift(a,i);D[i][(i+2)%3]=shift(b,i);}for(auto&t:F3){string w=D[t[0]-'0'][t[1]-'0']+D[t[1]-'0'][t[2]-'0'];for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j){auto p=w.find(D[i][j],1);check(p==string::npos||p>=size_t(n),"nonaligned image occurrence");}}for(auto&t:F6){string w;for(int i=0;i<5;i++)w+=D[t[i]-'0'][t[i+1]-'0'];check(sf(w),"square in five-block image");}}
string dec(const string&s,int r,int p){string t;for(int i=r;i<int(s.size());i+=p)t+=s[i];return t;}
int main(){string a,b;cin>>a>>b;check(a.size()==27300&&b.size()==27300,"bad template length");for(char c:a+b)check(c>='0'&&c<='2',"bad letter");auto F3=factors(3),F6=factors(6);check(F3.size()==12&&F6.size()==42,"bad factor census");for(int r=0;r<13;r++){edge(dec(a,r,13),dec(b,r,13),F3,F6);cout<<"residue "<<r<<" verified\n";}edge(dec(a,0,35),dec(b,0,35),F3,F6);cout<<"step 35 verified\n";edge(a,b,F3,F6);cout<<"full word verified: p=13,q=35 POSITIVE\n";}
