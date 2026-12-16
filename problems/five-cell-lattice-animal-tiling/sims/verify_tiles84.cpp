// Independent verifier: exact quotient coverage and orbit-weight completeness.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <sstream>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using P=pair<int,int>;using Shape=array<P,5>;
Shape norm(Shape s){int a=s[0].first,b=s[0].second;for(auto [x,y]:s){a=min(a,x);b=min(b,y);}for(auto&[x,y]:s){x-=a;y-=b;}sort(s.begin(),s.end());return s;}
Shape signed_perm(Shape s,int sw,int sx,int sy){for(auto&[x,y]:s){if(sw)swap(x,y);x*=sx;y*=sy;}return norm(s);}
Shape rot(Shape s,int r){for(auto&[x,y]:s){int a=x,b=y;if(r==1){x=-b;y=a;}else if(r==2){x=-a;y=-b;}else if(r==3){x=b;y=-a;}}return norm(s);}
int rem(int x,int a){return (x%a+a)%a;}
vector<int> ints(string s){for(char&c:s)if(c==',')c=' ';istringstream in(s);vector<int>v;int x;while(in>>x)v.push_back(x);return v;}
int main(int argc,char**argv){if(argc!=3)return 2;ifstream in(argv[1]);int side=stoi(argv[2]);if(side<3||side>16||!in)return 2;string line;uint64_t total=0,k=0;unordered_set<uint64_t>seen;map<int,uint64_t>hist;auto die=[&](string msg){cerr<<"FAIL line "<<k<<" "<<msg<<endl;exit(1);};while(getline(in,line)){++k;auto p=line.find('\t'),q=line.find('\t',p+1);if(p==string::npos||q==string::npos)die("tabs");auto v=ints(line.substr(0,p)),l=ints(line.substr(p+1,q-p-1)),t=ints(line.substr(q+1));if(v.size()!=10||l.size()!=3||t.size()%3)die("tokens");Shape s;for(int i=0;i<5;++i)s[i]={v[2*i],v[2*i+1]};if(s!=norm(s)||adjacent_find(s.begin(),s.end())!=s.end())die("shape");set<Shape>orb;for(int sw=0;sw<2;++sw)for(int sx:{-1,1})for(int sy:{-1,1})orb.insert(signed_perm(s,sw,sx,sy));if(s!=*orb.begin())die("canonical");uint64_t key=0;int w=0,h=0;for(auto[x,y]:s){if(x<0||y<0||x>=side||y>=side)die("bounds");w=max(w,x+1);h=max(h,y+1);key=(key<<8)|uint64_t(16*x+y);}if(!seen.insert(key).second)die("duplicate");total+=orb.size()*uint64_t(side-w+1)*uint64_t(side-h+1);
 int a=l[0],b=l[1],c=l[2];if(a<=0||c<=0||a>1000000||c>1000000||b<0||b>=a||int64_t(a)*c%5||int64_t(a)*c>1000000)die("lattice");int d=a*c;vector<int>used(d);if(t.size()!=size_t(3*d/5))die("tile count");for(size_t i=0;i<t.size();i+=3){int r=t[i],tx=t[i+1],ty=t[i+2];if(r<0||r>=4||tx<0||tx>=a||ty<0||ty>=c)die("placement");for(auto[x,y]:rot(s,r)){x+=tx;y+=ty;int yr=rem(y,c),xp=rem(x-((y-yr)/c)*b,a),id=a*yr+xp;if(used[id]++)die("collision");}}if(find(used.begin(),used.end(),0)!=used.end())die("gap");++hist[d];}
 uint64_t raw=1;for(int i=0;i<5;++i)raw=raw*(side*side-i)/(i+1);
 if(total!=raw)die("incomplete: "+to_string(total)+" vs "+to_string(raw));cout<<"PASS side="<<side<<" classes="<<seen.size()<<" raw="<<total<<endl;for(auto[d,n]:hist)cout<<d<<": "<<n<<endl;}
