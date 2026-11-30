// Exact integer certificate for the ten-coordinate trace theorem.
// g++ -O3 -std=c++17 trace10-cover-agent46.cpp -o check && ./check
#include <bits/stdc++.h>
using namespace std; using U=__uint128_t;using B=bitset<210>;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(U x){uint64_t a=x;return a?__builtin_ctzll(a):64+__builtin_ctzll((uint64_t)(x>>64));}
U bit(int i){return (U)1<<i;}
vector<int> tr,fo,fi; U cover[120],cand[126]; B shadow[120],sub[126][2]; U allP,allT; long long calls[12],sol[12],equalcnt[12],feasCount[12]; const int maxz=9;int minforced[12];vector<int> chosen;
int lhs[210][6], side[210][6], nsh[210];
bool rank5(B Y){
 array<int,126> ori;ori.fill(-1);
 for(int i=0;i<126;i++){
  int a=(Y&sub[i][0]).count(),b=(Y&sub[i][1]).count();
  if(a<2&&b<2)return false;
  if(a<2)ori[i]=0; // side 0 selected, side 1 contains >=2 Y
  if(b<2)ori[i]=1;
 }
 function<bool(array<int,126>)> rec5=[&](array<int,126> o){
  bool changed=true;
  while(changed){changed=false;
   for(int j=0;j<210;j++)if(!Y[j]){
    int got=0,unk=0;for(int z=0;z<nsh[j];z++){
     int p=lhs[j][z],s=side[j][z];if(o[p]==-1)unk++;else if(o[p]==s)got++;
    }
    if(got+unk<3)return false;
    if(got+unk==3&&unk){for(int z=0;z<nsh[j];z++)if(o[lhs[j][z]]==-1){o[lhs[j][z]]=side[j][z];changed=true;}}
   }
  }
  int p=find(o.begin(),o.end(),-1)-o.begin();if(p==126)return true;
  o[p]=0;if(rec5(o))return true;o[p]=1;return rec5(o);
 };
 return rec5(ori);
}
bool tryY(U z,B Y,B C,int limit){
 while(true){
  if((int)Y.count()>limit)return false;
  B oldY=Y,oldC=C;
  for(int i=0;i<120;i++)if(!(z&bit(i))){int n=(Y&shadow[i]).count();if(n>3)return false;if(n==3)C&=~(shadow[i]&~Y);}
  int best=-1,bests=100,besta=-1,bestb=-1;
  for(int i=0;i<126;i++){
   int a=(Y&sub[i][0]).count(),b=(Y&sub[i][1]).count();if(a>=2||b>=2)continue;
   B pa=C&sub[i][0],pb=C&sub[i][1];int m=pa.count(),n=pb.count();
   if(m<2&&n<2)return false;
   if(m<2&&n==2)Y|=pb;
   if(n<2&&m==2)Y|=pa;
   int pca=m<2?0:m-a,pcb=n<2?0:n-b;
   int ways=(pca?(a==1?pca:pca*(pca-1)/2):0)+(pcb?(b==1?pcb:pcb*(pcb-1)/2):0);
   if(ways<bests){best=i;bests=ways;besta=a;bestb=b;}
  }
  if((Y&~C).any())return false;
  if(Y!=oldY||C!=oldC)continue;
  if(best==-1){
   if(rank5(Y))return true;
   // Extra Y may be necessary to enable further middle orientations or remove
   // a selected four-set constraint. Enumerate them if budget permits.
   if((int)Y.count()==limit)return false;
   B rem=C&~Y;
   for(int j=0;j<210;j++)if(rem[j]){B YY=Y;YY.set(j);if(tryY(z,YY,C,limit))return true;C.reset(j);}
   return false;
  }
  for(int s=0;s<2;s++){
   int n=s?bestb:besta;B opt=(C&sub[best][s])&~Y;vector<int> ids;for(int j=0;j<210;j++)if(opt[j])ids.push_back(j);
   for(int i=0;i<(int)ids.size();i++){
    B YY=Y;YY.set(ids[i]);if(n==1){if(tryY(z,YY,C,limit))return true;}
    else for(int j=i+1;j<(int)ids.size();j++){B ZZ=YY;ZZ.set(ids[j]);if(tryY(z,ZZ,C,limit))return true;}
   }
  }
  return false;
 }
}
void inspect(U z,B C,int d){
 sol[d]++; assert(d>=7); B forced=0;
 if(d==7){int all=0;for(int i:chosen){all|=tr[i];for(int j:chosen)if(i!=j)assert(__builtin_popcount(tr[i]&tr[j])==1);}assert(__builtin_popcount(all)==7);}
 for(int i=0;i<126;i++){
  B a=C&sub[i][0],b=C&sub[i][1];int m=a.count(),n=b.count();
  if(m<2&&n<2)return;
  if(m<2&&n==2)forced|=b;
  if(n<2&&m==2)forced|=a;
 }
 int mf=forced.count();minforced[d]=min(minforced[d],mf);
 int thresh=63-2*d;
 if(d==7)assert(mf==49&&C.count()==49);
 if(mf<=thresh){feasCount[d]++;if(tryY(z,forced,C,thresh)){
  equalcnt[d]++;assert(d==7);
 }}
}
void rec(U z,U forbid,U uncovered,B C,int d){
 calls[d]++;
 if(!uncovered){inspect(z,C,d);if(d<maxz){U allowed=allT&~(z|forbid);while(allowed){int t=first(allowed);allowed&=allowed-1;chosen.push_back(t);rec(z|bit(t),forbid,0,C|shadow[t],d+1);chosen.pop_back();forbid|=bit(t);}}return;}
 if(d==maxz)return;
 int rem=maxz-d, u=pc(uncovered);U allowed=allT&~(z|forbid);
 int hist[22]={};U a=allowed;while(a){int t=first(a);a&=a-1;hist[pc(cover[t]&uncovered)]++;}
 int bound=0,left=rem;for(int j=21;j>=1&&left;j--){int take=min(left,hist[j]);bound+=take*j;left-=take;}
 if(bound<u)return;
 int best=100,p=-1;U pcan=0,x=uncovered;
 while(x){int i=first(x);x&=x-1;U c=cand[i]&allowed;int n=pc(c);if(n<best){best=n;p=i;pcan=c;if(n<=1)break;}}
 if(best==0)return;
 vector<pair<int,int>> opts;while(pcan){int t=first(pcan);pcan&=pcan-1;opts.push_back({-pc(cover[t]&uncovered),t});}sort(opts.begin(),opts.end());
 for(auto [neg,t]:opts){
  if(-neg+ (rem-1)*21>=u){chosen.push_back(t);rec(z|bit(t),forbid,uncovered&~cover[t],C|shadow[t],d+1);chosen.pop_back();}
  forbid|=bit(t);
 }
}
int main(){fill(minforced,minforced+12,1000);
 for(int x=0;x<1024;x++){int n=__builtin_popcount(x);if(n==3)tr.push_back(x);if(n==4)fo.push_back(x);if(n==5&&(x&1))fi.push_back(x);}
 assert(tr.size()==120&&fo.size()==210&&fi.size()==126);
 allP=(bit(126)-1);allT=bit(120)-1;
 for(int t=0;t<120;t++){for(int i=0;i<210;i++)if((tr[t]&fo[i])==tr[t])shadow[t].set(i);for(int i=0;i<126;i++)if((tr[t]&fi[i])==tr[t]||!(tr[t]&fi[i]))cover[t]|=bit(i),cand[i]|=bit(t);assert(pc(cover[t])==21);}
 for(int i=0;i<126;i++)for(int j=0;j<210;j++){if((fo[j]&fi[i])==fo[j]){sub[i][0].set(j);lhs[j][nsh[j]]=i;side[j][nsh[j]++]=0;}if(!(fo[j]&fi[i])){sub[i][1].set(j);lhs[j][nsh[j]]=i;side[j][nsh[j]++]=1;}}
 for(int j=0;j<210;j++)assert(nsh[j]==6);
 chosen.push_back(0);rec(bit(0),0,allP&~cover[0],shadow[0],1);
 assert(sol[7]==210&&equalcnt[7]==210);assert(sol[8]==27120&&equalcnt[8]==0);assert(sol[9]==1853355&&equalcnt[9]==0);
 for(int d=1;d<=maxz;d++)cout<<d<<" calls "<<calls[d]<<" sols "<<sol[d]<<" checked "<<feasCount[d]<<" equal "<<equalcnt[d]<<" minforced "<<minforced[d]<<"\n";
}
