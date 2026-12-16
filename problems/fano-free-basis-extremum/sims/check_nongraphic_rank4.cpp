#include <array>
#include <vector>
#include <iostream>
#include <cassert>
#include <algorithm>
using namespace std; using I=long long;
bool independent(const vector<int>& v){int span=1;for(int e:v){if(span>>e&1)return false;int add=0;for(int i=0;i<16;i++)if(span>>i&1)add|=1<<(i^e);span|=add;}return true;}
struct Search{
 vector<int> V;vector<array<int,4>> bases;int k;int w[9]={};I best=0,nodes=0;vector<int> bestw;vector<array<int,4>> baseBy[9];
 Search(vector<int> v):V(v),k(v.size()){
 for(int i=0;i<k;i++)for(int j=i+1;j<k;j++)for(int l=j+1;l<k;l++)for(int m=l+1;m<k;m++)if(independent({V[i],V[j],V[l],V[m]})){bases.push_back({i,j,l,m});baseBy[m].push_back({i,j,l,m});}}
 void rec(int i,int rem,I partial){if(i==k-2){++nodes;I A=0,B=0,C=0;for(auto t:baseBy[k-2])A+=I(w[t[0]])*w[t[1]]*w[t[2]];for(auto t:baseBy[k-1]){if(t[2]==k-2)C+=I(w[t[0]])*w[t[1]];else B+=I(w[t[0]])*w[t[1]]*w[t[2]];}
 auto test=[&](I x){if(x<0||x>rem)return;I q=partial+A*x+B*(rem-x)+C*x*(rem-x);if(q>best){best=q;w[k-2]=x;w[k-1]=rem-x;bestw.assign(w,w+k);}};
 test(0);test(rem);if(C){I x=(A-B+C*rem)/(2*C);test(x);test(x+1);test(x-1);}return;}
 I coeff=0;for(auto t:baseBy[i])coeff+=I(w[t[0]])*w[t[1]]*w[t[2]];
 for(int x=0;x<=rem;x++){w[i]=x;rec(i+1,rem-x,partial+coeff*x);}}
 I solve(int n){best=nodes=0;rec(0,n,0);return best;}
};
int main(){
 const I fmax[24]={1,4,12,28,44,68,104,154,224,320,448,576,736,936,1179,1476,1836,2268,2700,3204,3792,4468,5248,6144};
 const I cmax[24]={1,5,12,24,45,81,117,168,240,328,448,600,780,1008,1296,1584,1932,2352,2821,3381,4032,4752,5589,6561};
 Search F({4,5,6,7,8,9,10}),C({2,3,4,5,7,8,9,10,12});assert(F.bases.size()==28&&C.bases.size()==81);
 for(int n=4;n<=27;n++){I f=F.solve(n),c=C.solve(n);assert(f==fmax[n-4]&&c==cmax[n-4]);cout<<n<<" "<<f<<" "<<c<<" leaves="<<F.nodes<<","<<C.nodes<<"\n"<<flush;}
}
