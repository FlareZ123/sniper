#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;using I=long long;using W=__int128_t;
W p(I b){W z=1;for(int i=0;i<9;i++)z*=b;return z;}
int main(int argc,char**argv){const int N=100000000,L=50000000;const I M=25636699123453928LL,A=M-562;vector<int>c;for(int b=2;p(b)-1<=N;b++)c.push_back(p(b)-1);vector<uint16_t>d(N+1,65535);d[0]=0;int t=0;vector<int>counts(718),last(718);for(int s=1;s<=N;s++){int v=65535;for(int x:c){if(x>s)break;if(d[s-x]!=65535){assert(d[s-x]<65534);v=min(v,1+d[s-x]);}}d[s]=v;if(v!=65535){assert(v<=717);counts[v]++;last[v]=s;}if(s>=L)t=max(t,v);}assert(t==241);cout<<"tail "<<t<<endl;I w=N-L+1;while(L+w-1<A){I b=1;while(p(b+1)-p(b)<=w)++b;W z=W(w)+p(b)-1;w=z>=A?A:(I)z;t++;cout<<"width "<<w<<" t "<<t<<" b "<<b<<endl;}assert(t==259);I s=M-562;int h=0;while(s>N){I b=2;while(p(b+1)-1<=s)b++;s-=p(b)-1;h++;}assert(d[s]!=65535&&h+d[s]<=562);cout<<"M length562 shifted count "<<h+d[s]<<" remainder "<<s<<endl;int n=0,maxs=0;for(int j=716;j>=562;j--){n+=counts[j+1];maxs=max(maxs,last[j+1]);if(j%10==0||j==562||j==716)cout<<"j "<<j<<" count "<<n<<" maxoffset "<<maxs<<endl;}assert(n==322761&&maxs==15040674);if(argc>1){int j=atoi(argv[1]);assert(j>=562&&j<=716);for(int s=1;s<=N;s++)if(d[s]!=65535&&d[s]>j)cout<<s<<'\n';}}
