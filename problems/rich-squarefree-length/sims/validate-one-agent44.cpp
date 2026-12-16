#define main ignored_main
#include "gluecore-agent44.cpp"
#undef main
uint64_t cases=0,states=0;
void compare(RichState&a,RichState&b,const string&y,int zlen,int match){++states;for(int c=0;c<m+1;++c){char ch=c==m?'0'+m+1:'0'+c;
 int nm=match;if(match==zlen&&zlen<(int)y.size()&&ch==y[y.size()-1-zlen])++nm;
 bool valid_a=a.append(ch),valid_b=b.append(ch);
 bool accept=valid_b&&nm<(int)y.size();
 if(valid_a!=accept){cerr<<"mismatch y "<<y<<" Ctail "<<a.s<<" short "<<b.s<<" append "<<ch<<" actual "<<valid_a<<" predicted "<<accept<<" match "<<nm<<"\n";abort();}
 if(valid_a)compare(a,b,y,zlen+1,nm);if(valid_a)a.pop();if(valid_b)b.pop();}}
void checkcore(const string&y){++cases;string A(1,'0'+m),B(1,'0'+m+1),C=A+y+B+rev(y)+A+y+B;RichState a,b;a.init(C);b.init(y+B);compare(a,b,y,0,0);}
void all(RichState&s,int k){if(k==m)checkcore(s.s);for(int c=0;c<min(k+1,m);++c)if(s.append('0'+c)){all(s,max(k,c+1));s.pop();}}
int main(int argc,char**argv){m=argc>1?stoi(argv[1]):3;n=m+2;RichState s;all(s,0);cout<<"m "<<m<<" cores "<<cases<<" states "<<states<<"\n";}
