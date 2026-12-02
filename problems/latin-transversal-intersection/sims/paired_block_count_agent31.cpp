#include <bits/stdc++.h>
using namespace std; using U=unsigned long long;
struct DLX {
 vector<int>L,R,U_,D,C,S;int m; U nodes=0,ans=0;
 DLX(int m):m(m){L.resize(m+1);R.resize(m+1);U_.resize(m+1);D.resize(m+1);C.resize(m+1);S.resize(m+1);for(int i=0;i<=m;i++){L[i]=i?i-1:m;R[i]=i==m?0:i+1;U_[i]=D[i]=C[i]=i;}}
 void add(array<int,3> cols){int first=L.size();for(int k=0;k<3;k++){int c=cols[k],i=L.size();L.push_back(first+(k+2)%3);R.push_back(first+(k+1)%3);C.push_back(c);U_.push_back(U_[c]);D.push_back(c);D[U_[c]]=i;U_[c]=i;S[c]++;}}
 void cover(int c){R[L[c]]=R[c];L[R[c]]=L[c];for(int i=D[c];i!=c;i=D[i])for(int j=R[i];j!=i;j=R[j]){D[U_[j]]=D[j];U_[D[j]]=U_[j];S[C[j]]--;}}
 void uncover(int c){for(int i=U_[c];i!=c;i=U_[i])for(int j=L[i];j!=i;j=L[j]){S[C[j]]++;D[U_[j]]=j;U_[D[j]]=j;}R[L[c]]=c;L[R[c]]=c;}
 void search(){nodes++;if(R[0]==0){ans++;return;}int c=R[0];for(int j=R[c];j;j=R[j])if(S[j]<S[c]){c=j;if(!S[c])return;}cover(c);for(int i=D[c];i!=c;i=D[i]){for(int j=R[i];j!=i;j=R[j])cover(C[j]);search();for(int j=L[i];j!=i;j=L[j])uncover(C[j]);}uncover(c);}
};
// g++ -O3 -std=c++17 paired_block_count_agent31.cpp -o paired
// ./paired 1 ... ./paired 6; counts beyond this range may overflow uint64.
int main(int argc,char**argv){if(argc!=2)return 1;int k=atoi(argv[1]);if(k<1||k>6)return 1;int n=4*k; vector<int>C;for(int i=0;i<k;i++)for(int y=0;y<4;y++)C.push_back(4*i+y+4*(y%2));sort(C.begin(),C.end());DLX d(6*n);for(int g=0;g<2;g++)for(int r=0;r<n;r++)for(int j=0;j<n;j++){int c=C[j];if((r%4==0&&c%2)||(r%4==2&&!(c%2)))continue;int s=r+c+2*(r%4==0)-2;if(s<0||s>=2*n)continue;if(s==0&&g==1)continue;d.add({1+g*n+r,1+2*n+g*n+j,1+4*n+s});}d.search();cout<<"k="<<k<<" paired="<<2*d.ans<<" nodes="<<d.nodes<<"\n";}
