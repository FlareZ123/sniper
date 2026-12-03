#include <bits/stdc++.h>
using namespace std;
vector<int> tr,pt;int r[9],c[36],pidx[512],tidx[512],TT[84][3],TX[84][3],sel[8],skip[84];int mode,k,firstFree,slack;
uint64_t nodes=0,passed=0;set<vector<int>> canon;unordered_set<uint64_t> seen;vector<array<int,84>> perms;
void push(int j,int i){sel[i]=j;for(int x:TX[j])++r[x];for(int p:TT[j])++c[p];}
void pop(int j){for(int x:TX[j])--r[x];for(int p:TT[j])--c[p];}
int cost(int j){int x=0;for(int p:TT[j])x+=c[p]%2;return x;}
bool congruence(int base){int L=slack-base,ds[9]={};if(L<0)return false;int bb=0;for(int p=0;p<36;p++){int lb=c[p]/2;bb+=lb;for(int x=0;x<9;x++)if(pt[p]>>x&1)ds[x]+=lb;}assert(bb==base);int need=0,cap=0;for(int x=0;x<9;x++){int d=(2*r[x]%3-ds[x]%3+3)%3;if(d>L)return false;need+=d;cap+=(L-d)/3;}return need<=2*L&&(2*L-need)%3==0&&cap>=(2*L-need)/3;}
void accept(){if(mode==22){uint64_t key=0;for(int j=firstFree;j<k;j++)key=128*key+sel[j];if(seen.count(key))return;vector<int> v;for(int j=firstFree;j<k;j++)v.push_back(tr[sel[j]]);canon.insert(v);for(const auto&mp:perms){int q[5];for(int j=firstFree;j<k;j++)q[j-firstFree]=mp[sel[j]];sort(q,q+5);uint64_t z=0;for(int x:q)z=128*z+x;seen.insert(z);}return;}
 vector<int> labels(9);iota(labels.begin(),labels.end(),0);sort(labels.begin(),labels.end(),[](int a,int b){return r[a]<r[b]||(r[a]==r[b]&&a<b);});vector<int> best;auto f=[&](auto&&self,int st)->void{if(st==9){int mp[9];for(int j=0;j<9;j++)mp[labels[j]]=j;vector<int> q;for(int j=0;j<k;j++){int t=0;for(int x:TX[sel[j]])t|=1<<mp[x];q.push_back(t);}sort(q.begin(),q.end());if(best.empty()||q<best)best=q;return;}int en=st+1;while(en<9&&r[labels[en]]==r[labels[st]])++en;do{self(self,en);}while(next_permutation(labels.begin()+st,labels.begin()+en));};f(f,0);canon.insert(best);
}
void rec(int i,int st,int base){if(i==k){++nodes;if(congruence(base)){++passed;accept();}return;}for(int j=st;j<=84-(k-i);j++){if(skip[j])continue;int b=base+cost(j);if(b>slack)continue;push(j,i);rec(i+1,j+1,b);pop(j);}}
int main(int argc,char**argv){if(argc<2)return 2;mode=atoi(argv[1]);if(mode!=20&&mode!=21&&mode!=22)return 2;k=mode==20?5:mode==21?7:8;slack=mode==22?6:3;for(int b=0;b<512;b++){int s=__builtin_popcount((unsigned)b);if(s==2){pidx[b]=pt.size();pt.push_back(b);}if(s==3){tidx[b]=tr.size();tr.push_back(b);}}for(int j=0;j<84;j++){int n=0,z=0;for(int x=0;x<9;x++)if(tr[j]>>x&1)TX[j][n++]=x;for(int x:TX[j])TT[j][z++]=pidx[tr[j]^(1<<x)];}
 if(mode==20){firstFree=1;push(tidx[7],0);skip[tidx[7]]=1;rec(1,1,0);}
 if(mode==21){firstFree=2;push(tidx[7],0);skip[tidx[7]]=1;for(int b:{56,25,11}){if(argc>2&&atoi(argv[2])!=b)continue;int j=tidx[b],base=cost(j);skip[j]=1;push(j,1);rec(2,1,base);pop(j);skip[j]=0;}}
 if(mode==22){firstFree=3;vector<int> p={0,1,2,3,4,5,6,7,8};do{do{do{array<int,84> mp;for(int t=0;t<84;t++){int b=0;for(int x:TX[t])b|=1<<p[x];mp[t]=tidx[b];}perms.push_back(mp);}while(next_permutation(p.begin()+5,p.end()));}while(next_permutation(p.begin()+2,p.begin()+5));}while(next_permutation(p.begin(),p.begin()+2));assert(perms.size()==288);int base=0;for(int x=2;x<5;x++){int j=tidx[3|(1<<x)];skip[j]=1;base+=cost(j);push(j,x-2);}rec(3,0,base);}
 cout<<"mode="<<mode<<" leaves="<<nodes<<" passing="<<passed<<" patterns="<<canon.size()<<endl;if(mode!=21||argc==2)assert(canon.size()==(mode==20?3:mode==21?44:3120));for(auto v:canon){cout<<"R:";for(int x:v)cout<<" "<<x;cout<<endl;}
}
