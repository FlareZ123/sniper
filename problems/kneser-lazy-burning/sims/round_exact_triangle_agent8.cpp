#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;
Mask bit(int i){return Mask(1)<<i;}
vector<Mask> schedule(int r,int k){
 assert(r>k&&k>=4); vector<Mask>s;
 auto row=[&](int j,int anchor,Mask old,Mask Q){Mask w=old|(Q<<(r*j));int color=0;if(anchor){w|=anchor;if(__builtin_popcount((unsigned)anchor)==1)color=__builtin_ctz((unsigned)anchor);else assert(j==k-1);}for(int i=j+1;i<k;++i)w|=bit(r*i+color);assert(__builtin_popcount(w)==k);return w;};
 for(int c=0;c<r-1;++c){Mask w=0;for(int i=0;i<k;++i)w|=bit(r*i+c);s.push_back(w);}
 for(int c=0;c<r;++c)if(c!=1)s.push_back(row(1,bit(1),0,bit(c)));s.push_back(row(1,bit(1),bit(0),0));
 auto oldpool=[&](int j){vector<int>X{0};for(int i=r;i<r*j;++i)X.push_back(i);return X;};
 for(int j=2;j<k-1;++j){auto X=oldpool(j);Mask S=0;for(int i=0;i<j;++i)S|=bit(X[i]);Mask T=S|bit(X[j]);for(int c=1;c<r;++c)s.push_back(row(j,0,S,bit(c)));s.push_back(row(j,0,T,0));}
 int j=k-1;auto X=oldpool(j);Mask D=0;int pos=0;for(int a=0;a<j-2;++a)D|=bit(X[pos++]);
 vector<Mask> sets(r);for(int l=1;l<r-2;++l){Mask p=bit(X[pos++]);sets[l]|=p;sets[l+1]|=p;}
 for(int l=1;l<r;++l){while(__builtin_popcount(sets[l])<j)sets[l]|=bit(X[pos++]);s.push_back(sets[l]|bit(r*j+l));}
 assert(pos==(int)X.size());assert((int)s.size()==r*k-2);
 s.push_back(D|bit(1)|bit(r*j)|bit(r*j+1));Mask high=0;for(int l=0;l<r&&__builtin_popcount(high)<k;++l)if(l!=2)high|=bit(r*j+l);assert(__builtin_popcount(high)==k);s.push_back(high);s.push_back(0);return s;
}
struct Checker{int n,k;Mask U;vector<Mask>vertices;vector<uint8_t>B,memo;vector<vector<Mask>> bypoint;
 Checker(int n,int k):n(n),k(k),U(bit(n)-1),B(bit(n)),memo(bit(n)),bypoint(n){for(Mask m=bit(k)-1;m<=U;){vertices.push_back(m);Mask c=m&(-m),a=m+c;if(a>U||!a)break;m=(((a^m)>>2)/c)|a;}}
 bool cover(Mask m){if(m==0)return true;if(__builtin_popcount(m)==k)return B[m];if(memo[m])return memo[m]==2;int p=__builtin_ctz(m);for(Mask v:bypoint[p])if((v&m)==v&&cover(m^v)){memo[m]=2;return true;}memo[m]=1;return false;}
 void replay(const vector<Mask>&s){size_t count=0;int t=0;for(Mask source:s){++t;fill(memo.begin(),memo.end(),0);for(auto&l:bypoint)l.clear();for(Mask v:vertices)if(B[v])for(Mask m=v;m;m&=m-1)bypoint[__builtin_ctz(m)].push_back(v);vector<Mask>newly;for(Mask v:vertices)if(!B[v]&&cover(U^v))newly.push_back(v);if(source&&!B[source]&&find(newly.begin(),newly.end(),source)==newly.end())newly.push_back(source);else{for(Mask v:newly)B[v]=2;for(Mask v:vertices)if(!B[v]){newly.push_back(v);break;}}for(Mask v:newly)B[v]=1;count+=newly.size();cout<<' '<<count<<flush;if(count==vertices.size())break;}cout<<" rounds="<<t<<" total="<<vertices.size()<<endl;assert(count==vertices.size());assert(t<=(int)s.size());}
};
int main(int argc,char**argv){int r=argc>1?atoi(argv[1]):5,k=argc>2?atoi(argv[2]):4;assert(r*k<=25);cout<<"r="<<r<<" k="<<k<<" counts:";Checker(r*k,k).replay(schedule(r,k));}
