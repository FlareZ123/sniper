#include <algorithm>
#include <bit>
#include <cstdint>
#include <iostream>
#include <map>
#include <stdexcept>
#include <vector>
using namespace std;using U=uint64_t;int pc(U x){return popcount(x);}int take(U&x){int i=countr_zero(x);x&=x-1;return i;}int main(int argc,char**argv){if(argc!=2)throw runtime_error("usage n");int n=stoi(argv[1]);if(n!=6)throw runtime_error("six only");int M=(1<<n)-1;vector<int>row;for(int a=0;a<=M;a++)if(pc(a)>=2&&pc(a)<=n-2)row.push_back(a);int k=row.size();if(k>=64)return 1;U all=(U(1)<<k)-1;vector<U>comp(k);for(int i=0;i<k;i++)for(int j=0;j<k;j++)if((row[i]&~row[j])&&(row[j]&~row[i])&&((row[i]|row[j])!=M))comp[i]|=U(1)<<j;
 auto common=[&](U s){U t=all;while(s)t&=comp[take(s)];return t;};auto closed=[&](U s){return common(common(s));};U a=closed(0);uint64_t concepts=0,cover=0,est=0;map<pair<int,int>,uint64_t>hist;int maxmin=0,maxsum=0;auto covers=[&](U x){int u=0,i=M;while(x){int r=row[take(x)];u|=r;i&=r;}return u==M&&i==0;};while(true){U b=common(a);concepts++;if(covers(a)&&covers(b)){cover++;int x=pc(a),y=pc(b);if(x>y)swap(x,y);hist[{x,y}]++;maxmin=max(maxmin,x);maxsum=max(maxsum,x+y);}bool found=false;for(int i=k-1;i>=0;i--)if(!(a>>i&1)){U pre=(U(1)<<i)-1;U b=closed((a&pre)|(U(1)<<i));if((b&pre)==(a&pre)){a=b;found=true;break;}}if(!found)break;if(concepts%10000000==0)cerr<<concepts<<" concepts, maxmin="<<maxmin<<"\n";}
 cout<<"concepts="<<concepts<<" covering="<<cover<<" maxmin="<<maxmin<<" maxsum="<<maxsum<<"\n";for(auto[p,c]:hist)cout<<p.first<<","<<p.second<<": "<<c<<"\n";if(concepts!=15553384||cover!=13771844||maxmin!=12||maxsum!=38)throw runtime_error("six closure count");cout<<"PASS six bicliques\n";}
