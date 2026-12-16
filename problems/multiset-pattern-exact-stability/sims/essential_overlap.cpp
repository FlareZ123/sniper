// Exhaustive extreme-endpoint search for the sufficient essential-overlap criterion.
// Build g++ -O3 -std=c++17 essential_overlap.cpp -o essential_overlap
// Run ./essential_overlap 17 3. All values are exact integers.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
int k; long long cnt,farfirst,firstforced; vector<int> p;
int shift(int d, bool *near=nullptr){
 int l=k-d;
 for(int i=0;i<l;i++)for(int j=i+1;j<l;j++)if((p[i]<p[j])!=(p[i+d]<p[j+d]))return -1;
 int L[40],R[40];
 for(int i=0;i<d;i++){L[i]=R[i]=0;for(int j=d;j<k;j++)L[i]+=p[j]<p[i];for(int j=0;j<l;j++)R[i]+=p[j]<p[l+i];}
 bool bad=false,n=false;
 for(int i=0;i<d;i++)for(int j=0;j<d;j++)if(L[i]==R[j]){bad=true;if(i>=j)n=true;}
 if(near)*near=n; return bad;
}
bool forced(int d,int a){
 int n=k+d;uint64_t R[64]={};
 for(int s:{0,d})for(int i=0;i<k;i++)for(int j=0;j<k;j++)if(p[i]<p[j])R[s+i]|=1ull<<(s+j);
 for(int z=0;z<n;z++)for(int i=0;i<n;i++)if(R[i]>>z&1)R[i]|=R[z];
 for(int i=0;i<k;i++)for(int j=0;j<k;j++)if(p[i]<p[j]&&!(R[a+i]>>(a+j)&1))return false;
 return true;
}
void test(){
 cnt++;if(p[0]!=0||p[k-1]!=k-1)return;
 vector<int> g(k);int db=-1;bool near=false;
 for(int d=1;d<k;d++){int t=shift(d,&near);g[d]=t;if(t==1&&db<0){if(near)return;db=d;}}
 if(db<0)return;farfirst++;bool ff=false;
 for(int b=1;b<db;b++)if(g[b]>=0&&g[db-b]>=0&&forced(db,b)){ff=true;break;}
 if(!ff)return;firstforced++;
 cerr<<"FIRST FORCED k="<<k<<" d="<<db<<" p=";for(auto x:p)cerr<<x<<",";cerr<<endl;
 for(int d=db+1;d<k;d++)if(g[d]==1){shift(d,&near);if(near)return;bool f=false;
  for(int a=1;a<d;a++)if(g[a]>=0&&g[d-a]>=0&&forced(d,a)){f=true;break;}
  if(!f)return;}
 cerr<<"NO ESSENTIAL k="<<k<<" p=";for(auto x:p)cerr<<x<<",";cerr<<endl;exit(1);
}
int main(int argc,char**argv){
 int maxk=argc>1?atoi(argv[1]):17,mink=argc>2?atoi(argv[2]):3;
 if(mink<3||maxk>20||mink>maxk)return 2;
 for(k=mink;k<=maxk;k++){cnt=farfirst=firstforced=0;p.resize(k);
  for(int d=1;d*2<k;d++){int l=k-d;vector<int> am,bm;
   for(int m=0;m<(1<<k);m++)if(__builtin_popcount((unsigned)m)==l){if(!(m&1))am.push_back(m);if(!(m>>(k-1)&1))bm.push_back(m);}
   for(int A:am)for(int B:bm){
    int ca[32],cb[32],pa=0,pb=0;for(int x=0;x<k;x++){if(A>>x&1)ca[pa++]=x;if(B>>x&1)cb[pb++]=x;}
    bool ok=true;int pr=-1,q=-1;
    for(int j=0;j<=l;j++){int a=j==l?k:ca[j],b=j==l?k:cb[j];if(a-pr>1&&b-q>1){ok=false;break;}pr=a;q=b;}
    if(!ok)continue;int f[32],in[32]={};fill(f,f+32,-1);
    for(int j=0;j<l;j++){f[cb[j]]=ca[j];in[ca[j]]++;if(ca[j]==cb[j]){ok=false;break;}}
    if(!ok)continue;int total=0;vector<vector<int>> large,small;int minlen=0,maxlen=0;bool same=false;
    for(int x=0;x<k;x++)if(!in[x]){vector<int> tr={x};while(f[tr.back()]>=0)tr.push_back(f[tr.back()]);total+=tr.size();
     if(x==0)minlen=tr.size();if(tr.back()==k-1){maxlen=tr.size();same=x==0;}
     if(tr.size()==k/d+1)large.push_back(tr);else if(tr.size()==k/d)small.push_back(tr);else{ok=false;break;}}
    if(!ok||total!=k||large.size()!=k%d||minlen!=(k-1)/d+1||maxlen!=k/d+(k%d!=0)||same!=((k-1)%d==0))continue;
    vector<int> i1(large.size()),i2(small.size());iota(i1.begin(),i1.end(),0);iota(i2.begin(),i2.end(),0);
    do{do{int r=0;for(int i:i1){for(int j=0;j<large[i].size();j++)p[r+j*d]=large[i][j];r++;}
      for(int i:i2){for(int j=0;j<small[i].size();j++)p[r+j*d]=small[i][j];r++;}test();
    }while(next_permutation(i2.begin(),i2.end()));}while(next_permutation(i1.begin(),i1.end()));
   }
  }
  cerr<<k<<" candidates="<<cnt<<" farfirst="<<farfirst<<" firstforced="<<firstforced<<endl;
 }
}
