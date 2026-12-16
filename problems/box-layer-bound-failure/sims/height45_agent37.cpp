#include <bits/stdc++.h>
using namespace std;
struct Bits{
 uint64_t a[3]={};
 void add(int i){a[i/64]|=1ull<<(i%64);}
 int count()const{return __builtin_popcountll(a[0])+__builtin_popcountll(a[1])+__builtin_popcountll(a[2]);}
 Bits operator|(const Bits&b)const{return {{a[0]|b.a[0],a[1]|b.a[1],a[2]|b.a[2]}};}
};
Bits tab[8][8][64][64];
int rp[6][6],cp[8][8],orb[840],order[8]={5,6,7,0,1,2,3,4},m[8];
uint64_t nodes[9]={},leaves=0;
constexpr int cap=8;
void dfs(int d,Bits used){
 ++nodes[d];
 if(d==8){++leaves;return;}
 int j=order[d],start=(d>0&&d<3)?m[order[d-1]]:0;
 for(int x=start;x<64;x++){
  Bits s=used;bool ok=true;
  for(int e=0;e<d;e++){int k=order[e];s=s|tab[j][k][x][m[k]];if(s.count()>cap){ok=false;break;}}
  if(ok){m[j]=x;dfs(d+1,s);}
 }
}
int main(){
 int n=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)rp[i][j]=rp[j][i]=n++;
 n=0;for(int i=0;i<8;i++)for(int j=i+1;j<8;j++)cp[i][j]=cp[j][i]=n++;
 auto ri=[](int i){return i<5?(i+1)%5:i;};
 auto ci=[](int j){return j<5?(j+1)%5:j;};
 vector<array<int,5>> slots;
 for(int i=0;i<6;i++)for(int h=i+1;h<6;h++)
 for(int j=0;j<8;j++)for(int k=j+1;k<8;k++)for(int c=0;c<2;c++)slots.push_back({i,h,j,k,c});
 assert(slots.size()==840);
 fill(orb,orb+840,-1);
 int nc=0;
 for(int z=0;z<840;z++)if(orb[z]<0){
   auto [i,h,j,k,c]=slots[z];int q=z;
   for(int t=0;t<5;t++){
     assert(orb[q]==-1);orb[q]=nc;
     i=ri(i);h=ri(h);if(i>h)swap(i,h);
     j=ci(j);k=ci(k);if(j>k)swap(j,k);
     q=2*(rp[i][h]*28+cp[j][k])+c;
   }
   assert(q==z);++nc;
 }
 assert(nc==168);
 const uint64_t base[]={182271781546311ULL,126052166180103ULL,231268128596435ULL,
 64486590150441ULL,186077438863156ULL,86388372089204ULL,
 31802560301669ULL,181335791582506ULL,113443293778409ULL};
 auto transform=[&](uint64_t x){
   uint64_t y=0;
   for(int j=0;j<8;j++)for(int i=0;i<6;i++)
     y|=((x>>(6*j+i))&1)<<(6*ci(j)+ri(i));
   return y;
 };
 set<uint64_t> layers;bool used[840]={};
 for(uint64_t a:base){
   uint64_t x=a;
   for(int t=0;t<5;t++){
     assert(x<(1ULL<<48));assert(layers.insert(x).second);
     int cnt=0;
     for(int z=0;z<840;z++){
       auto [i,h,j,k,c]=slots[z];
       if((x>>(6*j+i)&1)==c&&(x>>(6*j+h)&1)==c&&
          (x>>(6*k+i)&1)==c&&(x>>(6*k+h)&1)==c){
         assert(!used[z]);used[z]=true;++cnt;
       }
     }
     assert(cnt==18);x=transform(x);
   }
   assert(x==a);
 }
 assert(layers.size()==45&&count(used,used+840,true)==810);
 cout<<"45 layers, 810 distinct colored rectangle footprints\n";
 for(int j=0;j<8;j++)for(int k=0;k<8;k++)if(j!=k)for(int x=0;x<64;x++)for(int y=0;y<64;y++){
  Bits&b=tab[j][k][x][y];
  for(int i=0;i<6;i++)for(int h=i+1;h<6;h++){int c=x>>i&1;if(c==(x>>h&1)&&c==(y>>i&1)&&c==(y>>h&1))b.add(orb[2*(rp[i][h]*28+cp[j][k])+c]);}
 }
 dfs(0,{});
 const uint64_t expected[]={1,64,2080,45178,1310162,4533590,567460,580,0};
 assert(equal(nodes,nodes+9,expected));assert(leaves==0);
 cout<<"nodes";for(auto x:nodes)cout<<" "<<x;cout<<" leaves "<<leaves<<endl;
}
